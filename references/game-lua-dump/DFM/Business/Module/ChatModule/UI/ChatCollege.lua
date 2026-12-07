-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.ChatCollege
-- Debug sources: @ChatCollege.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatCollege = {}

-- Original source @ChatCollege.lua, lines 16-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:Ctor]
ChatCollege.Ctor = function(self)
  self._wtBtnMention = self:Wnd("Button_mention", UIButton)
  self._wtBtnMention:Event("OnClicked", self._OnMentionBtnClick, self)
  self._wtBtnUnread = self:Wnd("Button_UnRead", UIButton)
  self._wtTxtUnread = self:Wnd("TextBlock_115", UITextBlock)
  self._wtBtnUnread:Event("OnClicked", self._OnUnreadBtnClick, self)
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "WaterfallScrollView", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtWaterFallList.OnScrolling:Add(CreateCPlusCallBack(self._OnScrolling, self))
  self._wtWaterFallList.OnReachBottom:Add(CreateCPlusCallBack(self._OnReachBottom, self))
  self._unreadNum = 0
  self._chatUIPosList = {}
  self._showUnreadBtn = false
  self.SLOWTIME = 2.0
  self._bSlowScroll = true
  self._lastIndex = 0
end

-- Original source @ChatCollege.lua, lines 48-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:OnShow]
ChatCollege.OnShow = function(self)
  Module.Chat.Field:ResetChatTextHeight()
  Module.Chat:ReqCollegeChannelChat()
  self._chatSetting = UClientChatSetting.Get(GetWorld())
  Module.Chat.Field:SetChannel(ChatChannelType.CollegeChat)
  self:FetchChatContent()
  Module.Chat:StartReqCollegeChat("CollegeChannel")
  self:AddLuaEvent(Module.Chat.Config.evtReceiveNewCollegeChatGroup, self.OnReceiveNewChatGroup, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewAt, self._OnReceiveNewAt, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtWorldChatRemoveSpeech, self.OnWorldChatRemoveSpeech, self)
  self._UpdateSysAfterTranslated = UpdateSysAfterTranslated:NewIns()
  self._UpdateSysAfterTranslated:AddListeners(self, self._wtWaterFallList, ChatChannelType.CollegeChat)
  if DFMGameNotch:IsFoldDevice() and not self.statusHandle then
    self.statusHandle = DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self.OnFoldStatusChanged, self))
  end
end

-- Original source @ChatCollege.lua, lines 68-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:OnHide]
ChatCollege.OnHide = function(self)
  if self._UpdateSysAfterTranslated then
    self._UpdateSysAfterTranslated:CleanListeners()
    self._UpdateSysAfterTranslated = nil
  end
  Module.Chat:StopReqCollegeChat("CollegeChannel")
  self:RemoveAllLuaEvent()
  Module.Chat.Field:ResetLastChatVoice()
  Server.FrontEndChatServer:ClearAtChatMsg(ChatChannelType.CollegeChat)
  if self.statusHandle then
    DFMGameNotch.OnFoldStatusChanged:Remove(self.statusHandle)
    self.statusHandle = nil
  end
end

-- Original source @ChatCollege.lua, lines 85-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:OnClose]
ChatCollege.OnClose = function(self)
end

-- Original source @ChatCollege.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_OnGetBreakChildRecursiveLifeToggle]
ChatCollege.OnGetBreakChildRecursiveLifeToggle = function(self, uiState)
  return true
end

-- Original source @ChatCollege.lua, lines 97-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:OnReceiveNewChatGroup]
ChatCollege.OnReceiveNewChatGroup = function(self, channel, num, bSlow)
  num = setdefault(num, 1)
  bSlow = setdefault(bSlow, false)
  if channel ~= ChatChannelType.CollegeChat then
    return
  end
  local chatMsg, indexPos = Module.Chat.Field.CollegeViewModel:GetLatestMsg()
  self._chatSetting = UClientChatSetting.Get(GetWorld())
  if self._chatSetting and self._chatSetting.bAutoPlayCollege and chatMsg.content.msg_type == ChatMsgType.Voice then
    local lastChatVoice = Module.Chat.Field:GetLastChatVoice()
    if not lastChatVoice.isPlaying then
      Module.Chat.Field:SetLastChatVoice(indexPos, chatMsg.content.voice_data)
    end
  end
  self._wtWaterFallList:RefreshItemCount()
  local bScrollToEnd = self:ShouldScrollToEnd()
  if bScrollToEnd then
    if bSlow and 1 < num then
      self._bSlowScroll = true
      local internal = self.SLOWTIME / num
      self:_SlowScrollToEnd(internal, 1, num)
    else
      self:_ScrollToEnd()
    end
    self._unreadNum = 0
  elseif chatMsg.content.sender_id == Server.AccountServer:GetPlayerId() then
    self:_OnUnreadBtnClick()
  else
    self._unreadNum = self._unreadNum + num
    self:_UpdateUnreadBtnState()
  end
end

-- Original source @ChatCollege.lua, lines 140-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_OnReceiveNewAt]
ChatCollege.OnReceiveNewAt = function(self, channel, chatMsgList)
  if channel == ChatChannelType.CollegeChat then
    self._wtBtnMention:Visible()
  end
end

-- Original source @ChatCollege.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:OnWorldChatRemoveSpeech]
ChatCollege.OnWorldChatRemoveSpeech = function(self, playerIdList)
  self:FetchChatContent()
end

-- Original source @ChatCollege.lua, lines 152-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_OnGetItemCount]
ChatCollege.OnGetItemCount = function(self)
  local chatList = Module.Chat.Field.CollegeViewModel:GetChatList()
  return #chatList
end

-- Original source @ChatCollege.lua, lines 158-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_OnProcessItemWidget]
ChatCollege.OnProcessItemWidget = function(self, position, widget)
  if position <= 0 then
    return
  end
  local chatList = Module.Chat.Field.CollegeViewModel:GetChatList()
  local lastChatMsg = not table.isempty(chatList) and chatList[1].content
  if chatList[position - 1] then
    lastChatMsg = chatList[position - 1].content
  end
  local chatMsg = chatList[position]
  if chatMsg then
    if chatMsg.content.msg_type == ChatMsgType.Str and not chatMsg.content.showText then
      chatMsg.content.showText = ChatLogic.CombineTextAndEmoji(chatMsg.content)
    end
    widget:SetInfo(chatMsg.content, chatMsg.sender, lastChatMsg, position)
    self._chatUIPosList[position] = widget
  end
end

-- Original source @ChatCollege.lua, lines 178-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_OnScrolling]
ChatCollege.OnScrolling = function(self)
  self._showUnreadBtn = true
  self:_UpdateUnreadBtnState()
  loginfo("Chat waterfall _OnScrolling,showUnreadBtn:", self._showUnreadBtn)
end

-- Original source @ChatCollege.lua, lines 185-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_OnReachBottom]
ChatCollege.OnReachBottom = function(self)
  self._showUnreadBtn = false
  self:_UpdateUnreadBtnState()
  loginfo("Chat waterfall _OnReachBottom,showUnreadBtn:", self._showUnreadBtn)
end

-- Original source @ChatCollege.lua, lines 192-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_OnMentionBtnClick]
ChatCollege.OnMentionBtnClick = function(self)
  local atChatMsg = Server.FrontEndChatServer:GetAtChatMsgByChannel(ChatChannelType.CollegeChat)
  if atChatMsg[1] then
    local index = atChatMsg[1].index
    if 0 < index then
      self._wtWaterFallList:ScrollToIndex(index)
      Server.FrontEndChatServer:RemoveFirstAt(ChatChannelType.CollegeChat)
      if table.isempty(atChatMsg) then
        self._wtBtnMention:Collapsed()
      end
    end
  end
end

-- Original source @ChatCollege.lua, lines 207-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_OnUnreadBtnClick]
ChatCollege.OnUnreadBtnClick = function(self)
  self._wtWaterFallList:EndInertialScrolling()
  self:_ScrollToEnd()
  self._unreadNum = 0
  self._wtBtnUnread:Collapsed()
  self._showUnreadBtn = false
end

-- Original source @ChatCollege.lua, lines 215-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:OnFoldStatusChanged]
ChatCollege.OnFoldStatusChanged = function(self)
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @ChatCollege.lua, lines 225-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:FetchChatContent]
ChatCollege.FetchChatContent = function(self)
  Server.FrontEndChatServer:TriggerOpenChatCollegeUI()
  local atChatMsg = Server.FrontEndChatServer:GetAtChatMsgByChannel(ChatChannelType.CollegeChat)
  if not table.isempty(atChatMsg) then
    self._wtBtnMention:Visible()
  else
    self._wtBtnMention:Collapsed()
  end
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @ChatCollege.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:ShouldScrollToEnd]
ChatCollege.ShouldScrollToEnd = function(self)
  return not self._showUnreadBtn
end

-- Original source @ChatCollege.lua, lines 243-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_ScrollToEnd]
ChatCollege.ScrollToEnd = function(self)
  self:RemoveResidualScollEndTimer()
  local index = #Module.Chat.Field.CollegeViewModel:GetChatList()
  if index == 0 then
    return
  end
  self._wtWaterFallList:ScrollToEndByIndex(index)
  self._lastIndex = index
end

-- Original source @ChatCollege.lua, lines 253-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_SlowScrollToEnd]
ChatCollege.SlowScrollToEnd = function(self, internal, index, total)
  if not self._bSlowScroll then
    return
  end
  local chatList = Module.Chat.Field.CollegeViewModel:GetChatList()
  local curIndex = #chatList - total + index
  if curIndex < self._lastIndex or curIndex > #chatList or curIndex == 0 then
    return
  end
  self._wtWaterFallList:ScrollToEndByIndex(curIndex)
  self._lastIndex = curIndex
  self._timerHandle = Timer.DelayCall(internal, self._SlowScrollToEnd, self, internal, index + 1, total)
end

-- Original source @ChatCollege.lua, lines 268-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:RemoveResidualScollEndTimer]
ChatCollege.RemoveResidualScollEndTimer = function(self)
  if self._mScrollToEndTimer then
    self._mScrollToEndTimer:Stop()
    self._mScrollToEndTimer:Release()
    self._mScrollToEndTimer = nil
  end
end

-- Original source @ChatCollege.lua, lines 277-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:DelayScrollToEnd]
ChatCollege.DelayScrollToEnd = function(self)
  local function TimeArrive()
    self:_ScrollToEnd()
  end

  self:RemoveResidualScollEndTimer()
  if not self._mCurSelectedChannel then
    return
  end
  self._mScrollToEndTimer = Timer:NewIns(0.01, 0)
  self._mScrollToEndTimer:AddListener(TimeArrive)
  self._mScrollToEndTimer:Start()
end

-- Original source @ChatCollege.lua, lines 296-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:_UpdateUnreadBtnState]
ChatCollege.UpdateUnreadBtnState = function(self)
  local text = Module.Chat.Config.Loc.ReturnToEnd
  if self._unreadNum > 0 and self._unreadNum < 100 then
    text = StringUtil.PluralTextFormat(Module.Chat.Config.Loc.UnreadMessage, {
      MsgNum = self._unreadNum
    })
  elseif self._unreadNum > 99 then
    text = StringUtil.PluralTextFormat(Module.Chat.Config.Loc.UnreadMessage, {MsgNum = 99})
  end
  self._wtTxtUnread:SetText(text)
  local bShowBtn = not self:ShouldScrollToEnd()
  if bShowBtn then
    self._wtBtnUnread:Visible()
  else
    self._unreadNum = 0
    self._wtBtnUnread:Collapsed()
  end
end

-- Original source @ChatCollege.lua, lines 317-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatCollege][string:UpdateAddOneVisible]
ChatCollege.UpdateAddOneVisible = function(self)
  local sortList = {}
  for pos, ui in pairs(self._chatUIPosList) do
    if ui:GetPosition() == pos then
      table.insert(sortList, ui)
    else
      self._chatUIPosList[pos] = nil
    end
  end
  table.sort(sortList, function(a, b)
    return a:GetPosition() < b:GetPosition()
  end)
  local lastUI
  for _, ui in ipairs(sortList) do
    local position = ui:GetPosition()
    local chatList = Module.Chat.Field.CollegeViewModel:GetChatList()
    if chatList[position - 1] then
      local lastChatMsg = chatList[position - 1].content
      local chatMsg = ui:GetChatMsg()
      if chatMsg.msg_type == lastChatMsg.msg_type and chatMsg.msg_type == ChatMsgType.Str and chatMsg.showText == lastChatMsg.showText then
        ui:HideRepeatBtn(false)
        if lastUI then
          lastUI:HideRepeatBtn(true)
        end
      end
    end
    lastUI = ui
  end
end

return ChatCollege
