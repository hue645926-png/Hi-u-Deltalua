-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SafeRoomMsgHistory_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeRoomMsgHistory_PC = {}

-- Original source @SafeRoomMsgHistory_PC.lua, lines 80-82.
-- First live path: PRIMARY.debug.registry[number:24602]
SafeRoomMsgHistory_PC.SafeRoomMsgHistory_PC = function(self)
  return #self._validChatList
end

-- Original source @SafeRoomMsgHistory_PC.lua, lines 85-105.
-- First live path: PRIMARY.debug.registry[number:24604]
SafeRoomMsgHistory_PC.SafeRoomMsgHistory_PC__L85_105 = function(self, position, widget)
  if position <= 0 then
    return
  end
  local chatMsg = self._validChatList[position]
  if chatMsg then
    local finalText = ""
    if chatMsg.content.msg_type == ChatMsgType.Str then
      local offset = chatMsg.sender.player_id == Server.AccountServer:GetPlayerId() and 2 or StringUtil.GetRealWidth(chatMsg.sender.nick_name) + 1
      finalText = ChatLogic.CombineTextAndEmoji(chatMsg.content, 26, offset)
    end
    local msgInfo = {
      senderId = chatMsg.sender.player_id,
      senderName = chatMsg.sender.nick_name,
      content = finalText,
      channel = chatMsg.channel
    }
    widget:SetInfo(msgInfo)
  end
end

return SafeRoomMsgHistory_PC
