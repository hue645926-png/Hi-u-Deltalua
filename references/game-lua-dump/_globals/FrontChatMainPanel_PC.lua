-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @FrontChatMainPanel_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatMainPanel_PC = {}

-- Original source @FrontChatMainPanel_PC.lua, lines 61-61.
-- First live path: PRIMARY.debug.registry[number:23549][string:_wtMossMainPanel].<metatable>[string:__index]
FrontChatMainPanel_PC.wtMossMainPanel_index = function()
  return function()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 574-582.
-- First live path: PRIMARY.debug.registry[number:23517]
FrontChatMainPanel_PC.FrontChatMainPanel_PC = function(self)
  self:AnnouncePosAdjust()
  if not self._mCurSelectedChannel then
    return 0
  end
  local chatList = self._mCurSelectedChannel:GetChatList()
  return #chatList
end

-- Original source @FrontChatMainPanel_PC.lua, lines 585-619.
-- First live path: PRIMARY.debug.registry[number:23519]
FrontChatMainPanel_PC.FrontChatMainPanel_PC__L585_619 = function(self, position, widget)
  if position <= 0 then
    return
  end
  local chatList = self._mCurSelectedChannel:GetChatList()
  local chatMsg = chatList[position]
  self:DynamicSetRenderOpacity(position, widget)
  if chatMsg then
    if chatMsg.content and chatMsg.content.flag == 1 then
      widget:SetSystemInfo(chatMsg)
      return
    end
    if chatMsg.custom_chat_channel == ChatChannelType.RecruitmentChat then
      widget:SetRecruitInfo(chatMsg)
      return
    end
    local channelInst = self._mFrontMulti_PC
    if chatMsg.custom_chat_channel == ChatChannelType.PrivateChatFriend then
      channelInst = self._mFrontChatPrivate_PC
    else
      channelInst = self._mFrontMulti_PC
    end
    local msgInfo = self:ConstructDisplayMsg(channelInst, chatMsg)
    if msgInfo then
      widget:SetInfo(msgInfo, position, self._ChatPanelEnable == false)
    end
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 621-625.
-- First live path: PRIMARY.debug.registry[number:23521]
FrontChatMainPanel_PC.FrontChatMainPanel_PC__L621_625 = function(self)
  if not self._ChatPanelEnable or self._mFrontChatInput_PC then
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 658-663.
-- First live path: PRIMARY.debug.registry[number:23527]
FrontChatMainPanel_PC.FrontChatMainPanel_PC__L658_663 = function(self)
  self:ScrollToEnd()
  self._unreadNum = 0
  self._wtBtnUnread:Collapsed()
  self:SetShouldShowUnread(false)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2060-2078.
-- First live path: PRIMARY.debug.registry[number:23535]
FrontChatMainPanel_PC.FrontChatMainPanel_PC__L2060_2078 = function(self)
  if self._hTips then
    Module.CommonTips:RemoveAssembledTips(self._hTips, self._wtTipsAnchor)
    self._hTips = nil
  end
  self._hTips = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonHDKeyTips_V1,
      data = {
        actionName = "ChatHallSwitchAction",
        bUIOnly = true
      }
    }
  }, self._wtTipsAnchor)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2080-2085.
-- First live path: PRIMARY.debug.registry[number:23537]
FrontChatMainPanel_PC.FrontChatMainPanel_PC__L2080_2085 = function(self)
  if self._hTips then
    Module.CommonTips:RemoveAssembledTips(self._hTips, self._wtTipsAnchor)
    self._hTips = nil
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2228-2230.
-- First live path: PRIMARY.debug.registry[number:23539]
FrontChatMainPanel_PC.FrontChatMainPanel_PC__L2228_2230 = function(self)
  Module.Chat.Config.evtChatHallActionSwitch:Invoke()
end

return FrontChatMainPanel_PC
