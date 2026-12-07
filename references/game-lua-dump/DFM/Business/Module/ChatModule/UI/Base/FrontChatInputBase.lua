-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase
-- Debug sources: @FrontChatInputBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatInputBase = {}

-- Original source @FrontChatInputBase.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:Ctor]
FrontChatInputBase.Ctor = function(self)
  self._UIInst = nil
  self._maxChatLen = Module.Chat.Config.MAXCHATLEN
  self._LastCommittedTextConsole = nil
end

-- Original source @FrontChatInputBase.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:ActivateState]
FrontChatInputBase.ActivateState = function(self, UIInst)
  self._isActivated = true
  self._UIInst = UIInst
end

-- Original source @FrontChatInputBase.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:UnActivateState]
FrontChatInputBase.UnActivateState = function(self)
  self._isActivated = false
  self._UIInst = nil
end

-- Original source @FrontChatInputBase.lua, lines 35-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:OnInit]
FrontChatInputBase.OnInit = function(self)
  local UIInst = self._UIInst
  self._wtEditTxtInput = UIInst:Wnd("DFEditableTextBox_184", UIWidgetBase)
  if not IsConsole() then
    self._wtEditTxtInput:Event("OnTextCommitted", self.OnEditTxtInputCommitted, self)
  else
    self._wtEditTxtInput:Event("OnTextCommitted", self.OnEditTxtInputCommittedConsole, self)
  end
  self._wtEditTxtInput:Event("OnTextChanged", self.OnEditTxtInputChanged, self)
end

-- Original source @FrontChatInputBase.lua, lines 48-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:OnReset]
FrontChatInputBase.OnReset = function(self)
  self._wtEditTxtInput:RemoveEvent("OnTextCommitted")
  self._wtEditTxtInput:RemoveEvent("OnTextChanged")
end

-- Original source @FrontChatInputBase.lua, lines 57-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:OnEditTxtInputCommitted]
FrontChatInputBase.OnEditTxtInputCommitted = function(self, text, commitType)
  text = tostring(text)
  local _, fixText = self:TextAfterCheck(text)
  self._wtEditTxtInput:SetText(fixText)
  Module.Chat.Field:SetChatInput(fixText)
  if DFHD_LUA ~= 1 or commitType ~= ETextCommit.OnEnter then
    return
  end
  if fixText == text then
    if text ~= "" then
      self:_OnSendBtnClick()
    elseif self._UIInst then
      self._UIInst:ApplyExitActivate()
      return
    end
  end
  Timer.DelayCall(0.001, self.FocusKeyboard, self)
end

-- Original source @FrontChatInputBase.lua, lines 79-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:OnEditTxtInputCommittedConsole]
FrontChatInputBase.OnEditTxtInputCommittedConsole = function(self, text, commitType)
  if DFHD_LUA ~= 1 or commitType ~= ETextCommit.OnEnter then
    return
  end
  if WidgetUtil.IsGamepad() == false then
    text = tostring(text)
    local _, fixText = self:TextAfterCheck(text)
    self._wtEditTxtInput:SetText(fixText)
    Module.Chat.Field:SetChatInput(fixText)
    if fixText == text and text ~= "" then
      if self._LastCommittedTextConsole == fixText then
        self._LastCommittedTextConsole = nil
        self:_OnSendBtnClick()
      else
        self._LastCommittedTextConsole = fixText
      end
    else
      self._LastCommittedTextConsole = nil
      if self._UIInst then
        self._UIInst:ApplyExitActivate()
      end
    end
  end
  Timer.DelayCall(0.001, self.FocusKeyboard, self)
end

-- Original source @FrontChatInputBase.lua, lines 113-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:OnEditTxtInputChanged]
FrontChatInputBase.OnEditTxtInputChanged = function(self, text)
  text = tostring(text)
  local _, fixText = self:TextAfterCheck(text)
  if fixText ~= text then
    self._wtEditTxtInput:SetText(fixText)
  end
  Module.Chat.Field:SetChatInput(fixText)
end

-- Original source @FrontChatInputBase.lua, lines 123-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:_OnSendBtnClick]
FrontChatInputBase.OnSendBtnClick = function(self)
  if not Module.Chat:CheckIfMinorChatAllowed() then
    return
  end
  local msg = self._wtEditTxtInput:GetText()
  if msg == "" or ChatLogic.InvalidMsgCheck(msg) then
    self._wtEditTxtInput:SetText("")
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.EmptyInput)
    return
  end
  local emojiList = {}
  msg = string.gsub(msg, "%[@.-%]", function(word)
    if ChatField:CheckNickValid(word) then
      return "<Chat_At2>" .. word .. "</>"
    else
      return word
    end
  end)
  msg, emojiList = self:_CheckEmoji(msg)
  local inputInst = self._UIInst:GetInputInst()
  if inputInst and inputInst.ShouldClear then
    inputInst:ShouldClear()
  end
  local curChatChannel = Module.Chat.Field:GetChatChannel_PC()
  if curChatChannel == ChatChannelType.PrivateChatFriend or curChatChannel == ChatChannelType.PrivateChatStanger then
    local playerId = Module.Chat.Field.PrivateMsgViewModel:GetCurChatPlayerId()
    Server.FrontEndChatServer:ChatPrivateSend(playerId, msg, emojiList)
  elseif curChatChannel == ChatChannelType.TeamChat then
    Server.FrontEndChatServer:ChatTeamSend(msg, emojiList)
  elseif curChatChannel == ChatChannelType.WorldChat then
    Server.FrontEndChatServer:ChatWorldSend(msg, emojiList)
  elseif curChatChannel == ChatChannelType.CollegeChat then
    Server.FrontEndChatServer:ChatCollegeSend(msg, emojiList)
  end
  self._wtEditTxtInput:SetText("")
  Module.Chat.Field:SetChatInput("")
end

-- Original source @FrontChatInputBase.lua, lines 168-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:FocusKeyboard]
FrontChatInputBase.FocusKeyboard = function(self)
  if WidgetUtil.IsGamepad() == true then
    WidgetUtil.SetUserFocusToWidget(self._wtEditTxtInput, true)
  else
    self._wtEditTxtInput:SetKeyboardFocus()
  end
end

-- Original source @FrontChatInputBase.lua, lines 176-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:TextAfterCheck]
FrontChatInputBase.TextAfterCheck = function(self, text)
  text = tostring(text)
  local _, fixText = StringUtil.GetRealWidth(text, self._maxChatLen)
  if fixText ~= text then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ExceedChatMaxLen)
  end
  return fixText ~= text, fixText
end

-- Original source @FrontChatInputBase.lua, lines 187-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.FrontChatInputBase][string:_CheckEmoji]
FrontChatInputBase.CheckEmoji = function(self, msg)
  local min, max = Module.Chat.Field:GetEmojiIdRange()
  local ret = ""
  local strList = StringUtil.StringSplit(msg, "%%")
  local emojiList = {}
  for index = 1, #strList do
    local str = strList[index]
    if index == 1 and string.sub(msg, 1, 1) ~= "%" then
      ret = ret .. str
    else
      local numLen = 0
      for i = 1, #str do
        local charisnum = tonumber(string.sub(str, i, i))
        if charisnum then
          local num = tonumber(string.sub(str, 1, i))
          if num and min <= num and max >= num then
            numLen = i
          end
        end
      end
      if 0 < numLen then
        local pos = string.len(ret)
        local indexStr = string.sub(str, 1, numLen)
        local emojiIndex = tonumber(indexStr)
        if ChatLogic.CheckEmojiValid(emojiIndex, pos) then
          table.insert(emojiList, {emoji_id = emojiIndex, position = pos})
        end
        ret = ret .. string.sub(str, numLen + 1)
      else
        ret = ret .. str
      end
    end
  end
  return ret, emojiList
end

return FrontChatInputBase
