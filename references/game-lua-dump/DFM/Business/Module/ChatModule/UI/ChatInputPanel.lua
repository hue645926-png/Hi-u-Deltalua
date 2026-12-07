-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.ChatInputPanel
-- Debug sources: @ChatInputPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatInputPanel = {}

-- Original source @ChatInputPanel.lua, lines 15-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:Ctor]
ChatInputPanel.Ctor = function(self)
  self._chatChannel = ChatChannelType.World
  self._wtNamedSlotContent = self:Wnd("DFCanvasPanel_199", UIWidgetBase)
  self._wtNamedSlot = self:Wnd("NamedSlot_180", UIWidgetBase)
  self._wtEditTxtInput = UIUtil.WndInputBoxWithBtn(self, "WBP_InputBoxWithBtn", -1, nil, CreateCallBack(self.OnEditTxtInputChanged, self), CreateCallBack(self.OnEditTxtInputCommitted, self), nil, nil, nil)
  self._wtBtnMask = self:Wnd("DFButton_109", UIButton)
  self._wtBtnMask:Event("OnClicked", self._OnMaskBtnClick, self)
  self._wtBtnSend = self:Wnd("wSendButton", UIButton)
  self._wtBtnSend:Event("OnClicked", self._OnSendBtnClick, self)
  self._wtCheckBoxEmoji = self:Wnd("wEmojiCheckBox", DFCommonCheckButtonOnly)
  self._wtCheckBoxEmoji:Event("OnCheckedBoxStateChangedNative", self._EmojiCheckStateChanged, self)
  self._wtCheckBoxShare = self:Wnd("wShareCheckBox", DFCommonCheckButtonOnly)
  self._wtCheckBoxShare:Event("OnCheckedBoxStateChangedNative", self._ShareCheckStateChanged, self)
  self._wtBtnVoice = self:Wnd("wVioceButton", UIButton)
  if IsHD() then
    self._wtBtnVoice:Event("OnClicked", self._OnBtnVoiceClicked, self)
    self._wtHDVoiceSlot = self:Wnd("PCVoice_Slot", UIWidgetBase)
  else
    self._wtBtnVoice:Event("OnPressed", self._OnBtnVoicePressed, self)
    self._wtBtnVoice:Event("OnReleased", self._OnBtnVoiceReleased, self)
    self._wtBtnVoice.OnButtonMouseMove:Add(self._OnButtonMouseMove, self)
  end
  self._wtCanvasInput = self:Wnd("wCanvasPanel_Input", UIWidgetBase)
  self._startRecordTime = nil
  self._endRecordTime = 0
  self._recordDuration = 0
  if DFHD_LUA == 1 then
    self._maxChatLen = Module.Chat.Config.MAXCHATLEN_HD
  else
    self._maxChatLen = Module.Chat.Config.MAXCHATLEN
  end
  self.mIsVoiceCooling = false
  self.mShouldResetEmojiBtnState = false
end

-- Original source @ChatInputPanel.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:GetActualEditInput]
ChatInputPanel.GetActualEditInput = function(self, editInputInst)
  return editInputInst.wtEditableTextBox
end

-- Original source @ChatInputPanel.lua, lines 90-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_ApplyChannelDefaultInputState]
ChatInputPanel.ApplyChannelDefaultInputState = function(self)
  local edit = self:GetActualEditInput(self._wtEditTxtInput)
  if not edit then
    return
  end
  edit:SetHintText(Module.Chat.Config.Loc.ChatInputHintText)
  local isPrivateChannel = self._chatChannel == ChatChannelType.PrivateChatFriend or self._chatChannel == ChatChannelType.PrivateChatStanger
  if isPrivateChannel then
    local info
    if Server.FrontEndChatServer and Server.FrontEndChatServer.GetChatPlayerInfo then
      info = Server.FrontEndChatServer:GetChatPlayerInfo()
    end
    if not info and Module.Chat.Field and Module.Chat.Field.GetNeedChatPlayerInfo then
      info = Module.Chat.Field:GetNeedChatPlayerInfo()
    end
    self:HideInput(not info)
  elseif self._chatChannel == ChatChannelType.TeamChat then
    local inTeam = false
    if Server.TeamServer and Server.TeamServer.IsInTeam and Server.TeamServer.GetTeamMatesNum then
      inTeam = Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamMatesNum() > 1
    end
    self:HideInput(not inTeam)
  else
    self:HideInput(false)
  end
end

-- Original source @ChatInputPanel.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnInitExtraData]
ChatInputPanel.OnInitExtraData = function(self, channel)
  self._chatChannel = channel
end

-- Original source @ChatInputPanel.lua, lines 127-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnOpen]
ChatInputPanel.OnOpen = function(self)
  if IsHD() and self._chatChannel ~= ChatChannelType.PrivateChatFriend and self._chatChannel ~= ChatChannelType.PrivateChatStanger then
    self:Elongation(true)
  else
    self:Elongation(false)
  end
  self:_ApplyChannelDefaultInputState()
end

-- Original source @ChatInputPanel.lua, lines 145-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnShowBegin]
ChatInputPanel.OnShowBegin = function(self)
  self:SetContentBG()
  if not IsHD() and not IsInEditor() then
    self._wtEditTextBtn = self:Wnd("wtEditTextBtn", UIButton)
    if not hasdestroy(self._wtEditTextBtn) then
      self._wtEditTextBtn:Visible()
      self._wtEditTextBtn:RemoveEvent("OnClicked")
      self._wtEditTextBtn:Event("OnClicked", self.OpenVirtualkeyboardManually, self)
    end
    local editTxtInput = self:GetActualEditInput(self._wtEditTxtInput)
    if editTxtInput then
      editTxtInput:SetIsKeyboardSendButtonEnabled(true)
      logerror("[jackalshen] SendButtonEnabled")
    end
  end
  if not IsHD() and not self._sendButtonPressedHandle then
    local editTxtInput = self:GetActualEditInput(self._wtEditTxtInput)
    if editTxtInput then
      self._sendButtonPressedHandle = editTxtInput.OnSendKeyPressed:Add(self._OnSendTextButtonPressed, self)
      logerror("[jackalshen] add sendbutton listener")
    end
  end
end

-- Original source @ChatInputPanel.lua, lines 171-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnShow]
ChatInputPanel.OnShow = function(self)
  self:AddListeners()
  self:SetVoiceButton()
  self:_CheckShowModule()
  self:OnInputInitVisible()
  if IsHD() and self._chatChannel ~= ChatChannelType.PrivateChatFriend and self._chatChannel ~= ChatChannelType.PrivateChatStanger then
    self:Elongation(true)
  else
    self:Elongation(false)
  end
  self:AddButtonMouseMove_Mobile()
end

-- Original source @ChatInputPanel.lua, lines 186-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnInputInitVisible]
ChatInputPanel.OnInputInitVisible = function(self)
  self:_ApplyChannelDefaultInputState()
end

-- Original source @ChatInputPanel.lua, lines 190-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnHideBegin]
ChatInputPanel.OnHideBegin = function(self)
  if not IsHD() and self._sendButtonPressedHandle then
    local editTxtInput = self:GetActualEditInput(self._wtEditTxtInput)
    if editTxtInput then
      editTxtInput.OnSendKeyPressed:Remove(self._sendButtonPressedHandle)
      self._sendButtonPressedHandle = nil
      logerror("[jackalshen] remove sendbutton listener")
    end
  end
end

-- Original source @ChatInputPanel.lua, lines 201-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnHide]
ChatInputPanel.OnHide = function(self)
  self:ForceRemoveVoiceRecord()
  self:ClearNamedSlot()
  self._wtBtnVoice.OnButtonMouseMove:Clear()
  self:RemoveAllLuaEvent()
  self:GetActualEditInput(self._wtEditTxtInput):SetHintText("")
  self:_CloseEmojiPanel()
end

-- Original source @ChatInputPanel.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnClose]
ChatInputPanel.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtNamedSlot)
end

-- Original source @ChatInputPanel.lua, lines 216-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_CheckShowModule]
ChatInputPanel.CheckShowModule = function(self)
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemSocialShare) == EFirstLockResult.Open then
    self._wtCheckBoxShare:Visible()
  else
    self._wtCheckBoxShare:Collapsed()
  end
  self._wtCheckBoxShare:Collapsed()
end

-- Original source @ChatInputPanel.lua, lines 226-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:SetAnchor]
ChatInputPanel.SetAnchor = function(self, uiIns)
  local commonAnchor = FAnchors()
  commonAnchor.Minimum = FVector2D(0, 0)
  commonAnchor.Maximum = FVector2D(1, 1)
  uiIns.Slot:SetAnchors(commonAnchor)
  uiIns.Slot:SetOffsets(FMargin(0, 0, 0, 0))
end

-- Original source @ChatInputPanel.lua, lines 235-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:AddButtonMouseMove_Mobile]
ChatInputPanel.AddButtonMouseMove_Mobile = function(self)
  if IsHD() then
    return
  end
  self._wtBtnVoice.OnButtonMouseMove:Clear()
  self._wtBtnVoice.OnButtonMouseMove:Add(self._OnButtonMouseMove, self)
end

-- Original source @ChatInputPanel.lua, lines 248-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:AddListeners]
ChatInputPanel.AddListeners = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtChatFriendModelChange, self.OnChatFriendChange, self)
  self:AddLuaEvent(Module.Chat.Config.evtRepeatSendLastMsg, self.OnRepeatSendLastMsg, self)
  self:AddLuaEvent(Module.Chat.Config.evtForbidInput, self.ForbidInput, self)
  self:AddLuaEvent(Module.Chat.Config.evtInputEmoji, self.OnInputEmoji, self)
  self:AddLuaEvent(Module.Chat.Config.evtVoicePanelCDOver, self.OnVoicePanelCDOver, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceUploadVoiceFile, self.OnUploadVoiceFileComplete, self)
  self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceStreamSpeechToText, self.OnRefreshSpeechTxt, self)
  self:AddLuaEvent(Module.Chat.Config.evtAtPlayer, self.OnAtPlayer, self)
  self:AddLuaEvent(Module.Chat.Config.evtCopyText, self.OnCopyText, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self._ShowModuleNtf, self)
  self:AddLuaEvent(Module.Chat.Config.evtChatVoiceRecordStart, self.OnChatVoiceRecordStart, self)
end

-- Original source @ChatInputPanel.lua, lines 267-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnChatFriendChange]
ChatInputPanel.OnChatFriendChange = function(self, info)
  self:_CloseEmojiPanel()
  local isPrivateChannel = self._chatChannel == ChatChannelType.PrivateChatFriend or self._chatChannel == ChatChannelType.PrivateChatStanger
  if isPrivateChannel then
    self:_ApplyChannelDefaultInputState()
  else
    self:HideInput(not info)
  end
end

-- Original source @ChatInputPanel.lua, lines 280-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnRepeatSendLastMsg]
ChatInputPanel.OnRepeatSendLastMsg = function(self, chatMsg)
  if not Module.Chat:CheckIfMinorChatAllowed() then
    return
  end
  if table.isempty(chatMsg) then
    return
  end
  chatMsg.text = string.gsub(chatMsg.text, "<Chat_At2>.-</>", function(word)
    return string.sub(word, 11, string.len(word) - 3)
  end)
  if self._chatChannel == ChatChannelType.PrivateChatFriend or self._chatChannel == ChatChannelType.PrivateChatStanger then
    Server.FrontEndChatServer:ChatPrivateSend(Server.FrontEndChatServer:GetChatPlayerInfo().player_id, chatMsg.text, chatMsg.emoji_list)
  elseif self._chatChannel == ChatChannelType.TeamChat then
    Server.FrontEndChatServer:ChatTeamSend(chatMsg.text, chatMsg.emoji_list)
  elseif self._chatChannel == ChatChannelType.WorldChat then
    Server.FrontEndChatServer:ChatWorldSend(chatMsg.text, chatMsg.emoji_list)
  elseif self._chatChannel == ChatChannelType.CollegeChat then
    Server.FrontEndChatServer:ChatCollegeSend(chatMsg.text, chatMsg.emoji_list)
  end
end

-- Original source @ChatInputPanel.lua, lines 301-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:ForbidInput]
ChatInputPanel.ForbidInput = function(self, bForbid)
  if bForbid then
    self._wtBtnMask:Visible()
    self._wtCheckBoxEmoji:SetVisibility(ESlateVisibility.HitTestInvisible)
    if self._chatChannel == ChatChannelType.TeamChat then
      self:GetActualEditInput(self._wtEditTxtInput):SetHintText(Module.Chat.Config.Loc.ForbidInput)
    end
  else
    self._wtBtnMask:Collapsed()
    self._wtCheckBoxEmoji:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self:_ApplyChannelDefaultInputState()
  end
end

-- Original source @ChatInputPanel.lua, lines 316-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnInputEmoji]
ChatInputPanel.OnInputEmoji = function(self, emojiId)
  local msg = self:GetActualEditInput(self._wtEditTxtInput):GetText()
  local newMsg = msg .. emojiId
  local _, fixMsg = StringUtil.GetRealWidth(newMsg, self._maxChatLen)
  if newMsg ~= fixMsg then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ExceedChatMaxLen)
  else
    self:GetActualEditInput(self._wtEditTxtInput):SetText(newMsg)
    Module.Chat.Field:SetChatInput(newMsg)
  end
end

-- Original source @ChatInputPanel.lua, lines 328-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnVoicePanelCDOver]
ChatInputPanel.OnVoicePanelCDOver = function(self, recordTime)
  if IsHD() then
    self._recordDuration = recordTime
    logerror("Horis Chat Voice Start Upload ")
    Module.GVoice:UploadRecordedFile()
  else
    self._voiceUIins = nil
    self._wtBtnVoice:ActiveRelease()
  end
end

-- Original source @ChatInputPanel.lua, lines 340-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnUploadVoiceFileComplete]
ChatInputPanel.OnUploadVoiceFileComplete = function(self, bSuc, filePath, fileId)
  loginfo("Horis Chat Voice Upload Finish", bSuc, filePath, fileId)
  if not bSuc then
    return
  end
  self._fileId = fileId
  self:SendVoiceData()
end

-- Original source @ChatInputPanel.lua, lines 349-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnRefreshSpeechTxt]
ChatInputPanel.OnRefreshSpeechTxt = function(self, text)
  loginfo("GVoice Horis Chat SpeechTxt Translate completed", text)
  self._voiceText = text
  self:SendVoiceData()
end

-- Original source @ChatInputPanel.lua, lines 356-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnAtPlayer]
ChatInputPanel.OnAtPlayer = function(self, atMsg)
  local msg = self:GetActualEditInput(self._wtEditTxtInput):GetText()
  if not string.find(msg, atMsg, 1, true) then
    self:OnInputEmoji(atMsg)
  end
end

-- Original source @ChatInputPanel.lua, lines 365-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnCopyText]
ChatInputPanel.OnCopyText = function(self, copyText)
  self:GetActualEditInput(self._wtEditTxtInput):SetText(copyText)
  Module.Chat.Field:SetChatInput(copyText)
end

-- Original source @ChatInputPanel.lua, lines 370-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_ShowModuleNtf]
ChatInputPanel.ShowModuleNtf = function(self, moduleId, isUnLock)
  if moduleId == SwitchSystemID.SwitchSyetemSocialShare then
    if isUnLock then
      self._wtCheckBoxShare:Visible()
    else
      self._wtCheckBoxShare:Collapsed()
    end
  end
end

-- Original source @ChatInputPanel.lua, lines 381-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnEditTxtInputCommitted]
ChatInputPanel.OnEditTxtInputCommitted = function(self, text, commitType)
  text = tostring(text)
  local _, fixText = StringUtil.GetRealWidth(text, self._maxChatLen)
  if fixText ~= text then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ExceedChatMaxLen)
  end
  self:GetActualEditInput(self._wtEditTxtInput):SetText(fixText)
  Module.Chat.Field:SetChatInput(fixText)
  logerror("[jackalshen] ChatInputPanel:OnEditTxtInputCommitted text=" .. text .. " commitType=" .. tostring(commitType))
  if DFHD_LUA == 1 and commitType == ETextCommit.OnEnter then
    if fixText == text and text ~= "" then
      self:_OnSendBtnClick()
    end
    Timer.DelayCall(0.001, self.FocusKeyboard, self)
  end
end

-- Original source @ChatInputPanel.lua, lines 400-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnEditTxtInputChanged]
ChatInputPanel.OnEditTxtInputChanged = function(self, text)
  text = tostring(text)
  local _, fixText = StringUtil.GetRealWidth(text, self._maxChatLen)
  if fixText ~= text then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ExceedChatMaxLen)
    self:GetActualEditInput(self._wtEditTxtInput):SetText(fixText)
  end
  Module.Chat.Field:SetChatInput(fixText)
end

-- Original source @ChatInputPanel.lua, lines 412-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OpenVirtualkeyboardManually]
ChatInputPanel.OpenVirtualkeyboardManually = function(self)
  self:GetActualEditInput(self._wtEditTxtInput):OpenVirtualKeyboardLua()
end

-- Original source @ChatInputPanel.lua, lines 417-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_OnSendTextButtonPressed]
ChatInputPanel.OnSendTextButtonPressed = function(self, text)
  logerror("[jackalshen] ChatInputPanel:_OnSendTextButtonPressed text=" .. text)
  if not IsHD() then
    local _, fixText = StringUtil.GetRealWidth(text, self._maxChatLen)
    if fixText == text and text ~= "" then
      self:GetActualEditInput(self._wtEditTxtInput):SetText(fixText)
      Module.Chat.Field:SetChatInput(fixText)
      self:_OnSendBtnClick()
    end
  end
end

-- Original source @ChatInputPanel.lua, lines 429-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_OnMaskBtnClick]
ChatInputPanel.OnMaskBtnClick = function(self)
  Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ForbidInput)
end

-- Original source @ChatInputPanel.lua, lines 434-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_OnSendBtnClick]
ChatInputPanel.OnSendBtnClick = function(self)
  if not Module.Chat:CheckIfMinorChatAllowed() then
    return
  end
  local msg = self:GetActualEditInput(self._wtEditTxtInput):GetText()
  msg = ChatLogic.RemoveUnofficialEmojiStr(msg)
  if string.len(msg) == 0 then
    msg = ""
    Module.Chat.Field:SetChatInput("")
  end
  if msg == "" or ChatLogic.InvalidMsgCheck(msg) then
    self:GetActualEditInput(self._wtEditTxtInput):SetText("")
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
  self:_CloseEmojiPanel()
  if self._chatChannel == ChatChannelType.PrivateChatFriend or self._chatChannel == ChatChannelType.PrivateChatStanger then
    local playerId = Module.Chat.Field.PrivateMsgViewModel:GetCurChatPlayerId()
    Server.FrontEndChatServer:ChatPrivateSend(playerId, msg, emojiList)
  elseif self._chatChannel == ChatChannelType.TeamChat then
    Server.FrontEndChatServer:ChatTeamSend(msg, emojiList)
  elseif self._chatChannel == ChatChannelType.WorldChat then
    Server.FrontEndChatServer:ChatWorldSend(msg, emojiList)
  elseif self._chatChannel == ChatChannelType.CollegeChat then
    Server.FrontEndChatServer:ChatCollegeSend(msg, emojiList)
  end
  self:GetActualEditInput(self._wtEditTxtInput):SetText("")
  Module.Chat.Field:SetChatInput("")
end

-- Original source @ChatInputPanel.lua, lines 475-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_EmojiCheckStateChanged]
ChatInputPanel.EmojiCheckStateChanged = function(self, bIsChecked)
  if not bIsChecked then
    if self._EmojiPanel then
      self._EmojiPanel:Collapsed()
    end
    self.mShouldResetEmojiBtnState = false
    self._wtCheckBoxEmoji:SetIsChecked(false)
  else
    if self._EmojiPanel then
      self._EmojiPanel:Visible()
    else
      Facade.UIManager:RemoveSubUIByParent(self, self._wtNamedSlot)
      self:ClearNamedSlot()
      local uiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ChatEmojiPanel, self._wtNamedSlot, nil, self, self._wtCheckBoxEmoji)
      self._EmojiPanel = getfromweak(uiIns)
      self._EmojiPanel:Visible()
    end
    self.mShouldResetEmojiBtnState = true
    self._wtCheckBoxEmoji:SetIsChecked(true)
  end
end

-- Original source @ChatInputPanel.lua, lines 497-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_ShareCheckStateChanged]
ChatInputPanel.ShareCheckStateChanged = function(self, bIsChecked)
  self:_CloseEmojiPanel()
  self._wtCheckBoxShare:SetIsChecked(false)
  Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.StayTuned)
  goto lbl_60
  if not bIsChecked then
    if self._SharePanel then
      self._SharePanel:Collapsed()
    end
  elseif self._SharePanel then
    self._wtNamedSlot:ClearChildren()
    self._wtNamedSlot:AddChild(self._SharePanel)
    self._SharePanel:Visible()
  else
    Facade.UIManager:RemoveSubUIByParent(self, self._wtNamedSlot)
    self:ClearNamedSlot()
    local uiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ChatShare, self._wtNamedSlot)
    self._SharePanel = getfromweak(uiIns)
  end
  ::lbl_60::
end

-- Original source @ChatInputPanel.lua, lines 523-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_OnBtnVoiceClicked]
ChatInputPanel.OnBtnVoiceClicked = function(self)
  if not Module.Chat:AllowVoiceUse() then
    return
  end
  if Module.GVoice:IsMicrophoneAvailable(true, true) then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtHDVoiceSlot)
    Facade.UIManager:AddSubUI(self, UIName2ID.ChatVoice_PC, self._wtHDVoiceSlot)
    self._fileId = nil
    self._voiceText = nil
  end
end

-- Original source @ChatInputPanel.lua, lines 541-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:SetVoiceButton]
ChatInputPanel.SetVoiceButton = function(self)
  if Module.GVoice:IsEnable() then
    self._wtBtnVoice:Visible()
  else
    self._wtBtnVoice:Collapsed()
  end
end

-- Original source @ChatInputPanel.lua, lines 550-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:SetContentBG]
ChatInputPanel.SetContentBG = function(self)
  self:ForbidInput(false)
  local weakUiIns, uiIns
  Facade.UIManager:RemoveSubUIByParent(self, self._wtNamedSlotContent)
  if self._chatChannel == ChatChannelType.PrivateChatFriend or self._chatChannel == ChatChannelType.PrivateChatStanger then
    weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ChatPrivate, self._wtNamedSlotContent)
    uiIns = getfromweak(weakUiIns)
  elseif self._chatChannel == ChatChannelType.WorldChat then
    local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ChatWorld, self._wtNamedSlotContent)
    uiIns = getfromweak(weakUiIns)
  elseif self._chatChannel == ChatChannelType.CollegeChat then
    local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ChatCollege, self._wtNamedSlotContent)
    uiIns = getfromweak(weakUiIns)
  elseif self._chatChannel == ChatChannelType.TeamChat then
    weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ChatTeam, self._wtNamedSlotContent)
    uiIns = getfromweak(weakUiIns)
  end
  self:SetAnchor(uiIns)
  self:GetActualEditInput(self._wtEditTxtInput):SetText(Module.Chat.Field:GetChatInput())
  self:_ApplyChannelDefaultInputState()
end

-- Original source @ChatInputPanel.lua, lines 576-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:FocusKeyboard]
ChatInputPanel.FocusKeyboard = function(self)
  self:GetActualEditInput(self._wtEditTxtInput):SetKeyboardFocus()
end

-- Original source @ChatInputPanel.lua, lines 581-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_CheckEmoji]
ChatInputPanel.CheckEmoji = function(self, msg)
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

-- Original source @ChatInputPanel.lua, lines 622-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_CloseEmojiPanel]
ChatInputPanel.CloseEmojiPanel = function(self)
  if not self.mShouldResetEmojiBtnState then
    return
  end
  self.mShouldResetEmojiBtnState = false
  self._wtCheckBoxEmoji:SetIsChecked(false)
  if self._EmojiPanel then
    self._EmojiPanel:Collapsed()
  end
end

-- Original source @ChatInputPanel.lua, lines 635-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:ForceRemoveVoiceRecord]
ChatInputPanel.ForceRemoveVoiceRecord = function(self)
  if self._voiceUIins then
    Facade.UIManager:CloseUI(self._voiceUIins)
  end
  self:RemoveVoiceRecordCool()
end

-- Original source @ChatInputPanel.lua, lines 643-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:AddVoiceRecordCoolTimer]
ChatInputPanel.AddVoiceRecordCoolTimer = function(self)
  self.mIsVoiceCooling = true
  self._timerVoiceCoolHandle = Timer:NewIns(0.275, 1)
  self._timerVoiceCoolHandle:AddListener(self.RemoveVoiceRecordCool, self)
  self._timerVoiceCoolHandle:Start()
end

-- Original source @ChatInputPanel.lua, lines 651-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:RemoveVoiceRecordCool]
ChatInputPanel.RemoveVoiceRecordCool = function(self)
  if self._timerVoiceCoolHandle then
    self._timerVoiceCoolHandle:Release()
    self._timerVoiceCoolHandle = nil
  end
  self.mIsVoiceCooling = false
end

-- Original source @ChatInputPanel.lua, lines 661-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_OnBtnVoicePressed]
ChatInputPanel.OnBtnVoicePressed = function(self)
  if not Module.Chat:AllowVoiceUse() then
    return
  end
  if self.mIsVoiceCooling then
    return
  end
  self:AddVoiceRecordCoolTimer()
  self:_CloseEmojiPanel()
  self._wtCheckBoxShare:SetIsChecked(false)
  if Module.GVoice:IsMicrophoneAvailable(true, true) then
    self._startRecordTime = nil
    Facade.UIManager:RemoveSubUIByParent(self, self._wtNamedSlot)
    self:ClearNamedSlot()
    local uiIns = Facade.UIManager:AddSubUI(self, UIName2ID.ChatVoicePanel, self._wtNamedSlot)
    self._voiceUIins = getfromweak(uiIns)
    self._fileId = nil
    self._voiceText = nil
    self._isUnderVoiceBtn = true
  end
end

-- Original source @ChatInputPanel.lua, lines 689-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_OnBtnVoiceReleased]
ChatInputPanel.OnBtnVoiceReleased = function(self)
  if self._voiceUIins then
    Facade.UIManager:CloseUI(self._voiceUIins)
    self._voiceUIins = nil
  else
    return
  end
  if not self._startRecordTime then
    self._startRecordTime = os.clock()
  end
  self._endRecordTime = os.clock()
  local recordTime = self._endRecordTime - self._startRecordTime
  self._startRecordTime = nil
  Module.GVoice:StopRecording()
  if recordTime < Module.Chat.Config.MINRECORDTIME then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.VoiceTooShort)
    return
  end
  self._recordDuration = math.min(15, math.ceil(recordTime))
  if self._isUnderVoiceBtn then
    logerror("Horis Chat Voice Start Upload ")
    Module.GVoice:UploadRecordedFile()
  end
  self._isUnderVoiceBtn = false
end

-- Original source @ChatInputPanel.lua, lines 719-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:_OnButtonMouseMove]
ChatInputPanel.OnButtonMouseMove = function(self, geometry, mouseEvent)
  if not self._wtBtnVoice:IsPressed() then
    return
  end
  local sceenPos = mouseEvent:GetScreenSpacePosition()
  self._isUnderVoiceBtn = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  if self._voiceUIins then
    self._voiceUIins:ChangeState(self._isUnderVoiceBtn)
  end
end

-- Original source @ChatInputPanel.lua, lines 730-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:SendVoiceData]
ChatInputPanel.SendVoiceData = function(self)
  if not Module.Chat:CheckIfMinorChatAllowed() then
    return
  end
  loginfo("Horis Chat Voice SendVoiceData", self._fileId, self._voiceText)
  local isCN = IsBuildRegionCN()
  if isCN and (not self._fileId or not self._voiceText) then
    return
  elseif not self._fileId then
    return
  end
  if self._chatChannel == ChatChannelType.PrivateChatFriend or self._chatChannel == ChatChannelType.PrivateChatStanger then
    Server.FrontEndChatServer:ChatPrivateSend(Server.FrontEndChatServer:GetChatPlayerInfo().player_id, "", {}, ChatMsgType.Voice, self._fileId, self._recordDuration, self._voiceText)
  elseif self._chatChannel == ChatChannelType.TeamChat then
    Server.FrontEndChatServer:ChatTeamSend("", {}, ChatMsgType.Voice, self._fileId, self._recordDuration, self._voiceText)
  elseif self._chatChannel == ChatChannelType.WorldChat then
    Server.FrontEndChatServer:ChatWorldSend("", {}, ChatMsgType.Voice, self._fileId, self._recordDuration, self._voiceText)
  elseif self._chatChannel == ChatChannelType.CollegeChat then
    Server.FrontEndChatServer:ChatCollegeSend("", {}, ChatMsgType.Voice, self._fileId, self._recordDuration, self._voiceText)
  end
  self._fileId = nil
  self._voiceText = nil
end

-- Original source @ChatInputPanel.lua, lines 757-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:OnChatVoiceRecordStart]
ChatInputPanel.OnChatVoiceRecordStart = function(self)
  self._startRecordTime = os.clock()
end

-- Original source @ChatInputPanel.lua, lines 764-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:HideInput]
ChatInputPanel.HideInput = function(self, bHide)
  if bHide then
    self._wtCanvasInput:Collapsed()
  else
    self._wtCanvasInput:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @ChatInputPanel.lua, lines 772-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatInputPanel][string:ClearNamedSlot]
ChatInputPanel.ClearNamedSlot = function(self)
  self._EmojiPanel = nil
  self._SharePanel = nil
  self._voiceUIins = nil
end

return ChatInputPanel
