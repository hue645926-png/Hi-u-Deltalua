-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.ChatTeam
-- Debug sources: @ChatTeam.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatTeam = {}

-- Original source @ChatTeam.lua, lines 17-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:Ctor]
ChatTeam.Ctor = function(self)
  self._wtBtnMention = self:Wnd("Button_mention", UIButton)
  self._wtBtnMention:Event("OnClicked", self._OnMentionBtnClick, self)
  self._wtBtnUnread = self:Wnd("Button_UnRead", UIButton)
  self._wtTxtUnread = self:Wnd("TextBlock_115", UITextBlock)
  self._wtBtnUnread:Event("OnClicked", self._OnUnreadBtnClick, self)
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "WaterfallScrollView", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtWaterFallList.OnScrolling:Add(CreateCPlusCallBack(self._OnScrolling, self))
  self._wtWaterFallList.OnReachBottom:Add(CreateCPlusCallBack(self._OnReachBottom, self))
  self._wtNotInTeam = self:Wnd("CanvasPanel_714", UIWidgetBase)
  self._wtSlotForContent = self:Wnd("EmptySlot", UIWidgetBase)
  self._unreadNum = 0
  self._chatUIPosList = {}
  self._showUnreadBtn = false
  self.isContentOwner = false
end

-- Original source @ChatTeam.lua, lines 47-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnInitExtraData]
ChatTeam.OnInitExtraData = function(self)
end

-- Original source @ChatTeam.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnOpen]
ChatTeam.OnOpen = function(self)
  self._wtNotInTeam:Collapsed()
  self._wtSlotForContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ChatTeam.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnShowBegin]
ChatTeam.OnShowBegin = function(self)
  self:UpdateNotInTeam()
end

-- Original source @ChatTeam.lua, lines 59-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnShow]
ChatTeam.OnShow = function(self)
  Module.Chat.Field:ResetChatTextHeight()
  self._chatSetting = UClientChatSetting.Get(GetWorld())
  Module.Chat.Field:SetChannel(ChatChannelType.TeamChat)
  self:AddListeners()
  self:FetchChatContent()
  Server.FrontEndChatServer:StopCountTeamUnreadNum()
  Server.FrontEndChatServer:SendTeamReadIndex()
  if DFMGameNotch:IsFoldDevice() and not self.statusHandle then
    self.statusHandle = DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self.OnFoldStatusChanged, self))
  end
end

-- Original source @ChatTeam.lua, lines 72-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnHide]
ChatTeam.OnHide = function(self)
  if self._UpdateSysAfterTranslated then
    self._UpdateSysAfterTranslated:CleanListeners()
    self._UpdateSysAfterTranslated = nil
  end
  self:RemoveAllLuaEvent()
  Server.FrontEndChatServer:ClearAtChatMsg(ChatChannelType.TeamChat)
  Module.Chat.Field:ResetLastChatVoice()
  Server.FrontEndChatServer:StartCountTeamUnreadNum()
  Server.FrontEndChatServer:SendTeamReadIndex()
  if self.statusHandle then
    DFMGameNotch.OnFoldStatusChanged:Remove(self.statusHandle)
    self.statusHandle = nil
  end
  self:_RemoveNoAnythingContent()
end

-- Original source @ChatTeam.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnClose]
ChatTeam.OnClose = function(self)
  self:_ClearNoAnythingContent()
end

-- Original source @ChatTeam.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_OnGetBreakChildRecursiveLifeToggle]
ChatTeam.OnGetBreakChildRecursiveLifeToggle = function(self, uiState)
  return true
end

-- Original source @ChatTeam.lua, lines 98-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:AddListeners]
ChatTeam.AddListeners = function(self)
  self._UpdateSysAfterTranslated = UpdateSysAfterTranslated:NewIns()
  self._UpdateSysAfterTranslated:AddListeners(self, self._wtWaterFallList, ChatChannelType.TeamChat)
  self:AddLuaEvent(Module.Chat.Config.evtFetchTeamChatMsgSucceed, self.OnFetchChatContent, self)
  self:AddLuaEvent(Module.Chat.Config.evtReceiveNewTeamChatGroup, self.OnReceiveNewChatGroup, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewAt, self._OnReceiveNewAt, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtChatRemoveSpeech, self.OnChatRemoveSpeech, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self.OnTeammateJoined, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self.OnTeammateLeft, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self.OnYouAreKicked, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self.OnYouLeaveTeam, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self.OnJoinTeam, self)
end

-- Original source @ChatTeam.lua, lines 114-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnFetchChatContent]
ChatTeam.OnFetchChatContent = function(self)
  local atChatMsg = Server.FrontEndChatServer:GetAtChatMsgByChannel(ChatChannelType.TeamChat)
  if not table.isempty(atChatMsg) then
    self._wtBtnMention:Visible()
  else
    self._wtBtnMention:Collapsed()
  end
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @ChatTeam.lua, lines 127-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnReceiveNewChatGroup]
ChatTeam.OnReceiveNewChatGroup = function(self, channel)
  if channel ~= ChatChannelType.TeamChat then
    return
  end
  local chatMsg, indexPos = Module.Chat.Field.TeamViewModel:GetLatestMsg()
  if self._chatSetting.bAutoPlayTeam and chatMsg.content.msg_type == ChatMsgType.Voice then
    local lastChatVoice = Module.Chat.Field:GetLastChatVoice()
    if not lastChatVoice.isPlaying then
      Module.Chat.Field:SetLastChatVoice(indexPos, chatMsg.content.voice_data)
    end
  end
  self._wtWaterFallList:RefreshItemCount()
  local bScrollToEnd = self:ShouldScrollToEnd()
  if bScrollToEnd then
    self:_ScrollToEnd()
    self._unreadNum = 0
  elseif chatMsg.content.sender_id == Server.AccountServer:GetPlayerId() then
    self:_OnUnreadBtnClick()
  else
    self._unreadNum = self._unreadNum + 1
    self:_UpdateUnreadBtnState()
  end
end

-- Original source @ChatTeam.lua, lines 156-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_OnReceiveNewAt]
ChatTeam.OnReceiveNewAt = function(self, channel, chatMsgList)
  if channel == ChatChannelType.TeamChat then
    self._wtBtnMention:Visible()
  end
end

-- Original source @ChatTeam.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnChatRemoveSpeech]
ChatTeam.OnChatRemoveSpeech = function(self, playerIdList)
  self:FetchChatContent()
end

-- Original source @ChatTeam.lua, lines 168-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnTeammateJoined]
ChatTeam.OnTeammateJoined = function(self, playerId)
  local TeammateInfo = Server.TeamServer:FindMember(playerId)
  local nickName = TeammateInfo.PlayerName
  self:UpdateNotInTeam()
end

-- Original source @ChatTeam.lua, lines 174-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnTeammateLeft]
ChatTeam.OnTeammateLeft = function(self, playerId)
  self:UpdateNotInTeam()
end

-- Original source @ChatTeam.lua, lines 190-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_OnGetItemCount]
ChatTeam.OnGetItemCount = function(self)
  local chatList = Module.Chat.Field.TeamViewModel:GetChatList()
  return #chatList
end

-- Original source @ChatTeam.lua, lines 196-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_OnProcessItemWidget]
ChatTeam.OnProcessItemWidget = function(self, position, widget)
  if position <= 0 then
    return
  end
  local chatList = Module.Chat.Field.TeamViewModel:GetChatList()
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

-- Original source @ChatTeam.lua, lines 218-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_OnScrolling]
ChatTeam.OnScrolling = function(self)
  self._showUnreadBtn = true
  self:_UpdateUnreadBtnState()
  loginfo("Chat waterfall _OnScrolling,showUnreadBtn:", self._showUnreadBtn)
end

-- Original source @ChatTeam.lua, lines 225-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_OnReachBottom]
ChatTeam.OnReachBottom = function(self)
  self._showUnreadBtn = false
  self:_UpdateUnreadBtnState()
  loginfo("Chat waterfall _OnReachBottom,showUnreadBtn:", self._showUnreadBtn)
end

-- Original source @ChatTeam.lua, lines 232-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_OnMentionBtnClick]
ChatTeam.OnMentionBtnClick = function(self)
  local atChatMsg = Server.FrontEndChatServer:GetAtChatMsgByChannel(ChatChannelType.TeamChat)
  if atChatMsg[1] then
    local index = atChatMsg[1].index
    if 0 < index then
      local offset = index * Module.Chat.Field:GetChatTextHeight()
      self._wtWaterFallList:ScrollToIndex(offset, index)
      Server.FrontEndChatServer:RemoveFirstAt(ChatChannelType.TeamChat)
      if table.isempty(atChatMsg) then
        self._wtBtnMention:Collapsed()
      end
    end
  end
end

-- Original source @ChatTeam.lua, lines 248-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_OnUnreadBtnClick]
ChatTeam.OnUnreadBtnClick = function(self)
  self._wtWaterFallList:EndInertialScrolling()
  self:_ScrollToEnd()
  self._unreadNum = 0
  self._wtBtnUnread:Collapsed()
  self._showUnreadBtn = false
end

-- Original source @ChatTeam.lua, lines 256-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:OnFoldStatusChanged]
ChatTeam.OnFoldStatusChanged = function(self)
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @ChatTeam.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:FetchChatContent]
ChatTeam.FetchChatContent = function(self)
  Server.FrontEndChatServer:ReqTeamChannelChatList()
end

-- Original source @ChatTeam.lua, lines 270-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:ShouldScrollToEnd]
ChatTeam.ShouldScrollToEnd = function(self)
  return not self._showUnreadBtn
end

-- Original source @ChatTeam.lua, lines 274-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_ScrollToEnd]
ChatTeam.ScrollToEnd = function(self)
  local index = #Module.Chat.Field.TeamViewModel:GetChatList()
  if index == 0 then
    return
  end
  local offset = index * Module.Chat.Field:GetChatTextHeight()
  self._wtWaterFallList:ScrollToEndByIndex(index)
end

-- Original source @ChatTeam.lua, lines 287-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_UpdateUnreadBtnState]
ChatTeam.UpdateUnreadBtnState = function(self)
  local text = Module.Chat.Config.Loc.ReturnToEnd
  if self._unreadNum > 0 and self._unreadNum < 100 then
    StringUtil.PluralTextFormat(Module.Chat.Config.Loc.UnreadMessage, {
      MsgNum = self._unreadNum
    })
  elseif self._unreadNum > 99 then
    text = StringUtil.PluralTextFormat(Module.Chat.Config.Loc.UnreadMessage, {MsgNum = "99+"})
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

-- Original source @ChatTeam.lua, lines 308-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:UpdateAddOneVisible]
ChatTeam.UpdateAddOneVisible = function(self)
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
    local chatList = Module.Chat.Field.TeamViewModel:GetChatList()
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

-- Original source @ChatTeam.lua, lines 342-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_IsInTeam]
ChatTeam.IsInTeam = function(self)
  return Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamMatesNum() > 1
end

-- Original source @ChatTeam.lua, lines 348-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:UpdateNotInTeam]
ChatTeam.UpdateNotInTeam = function(self)
  self._wtNotInTeam:Collapsed()
  Module.Chat.Config.evtForbidInput:Invoke(not self:_IsInTeam())
  local isInTeam = self:_IsInTeam()
  local chatList = Module.Chat.Field.TeamViewModel:GetChatList()
  local isChatListEmpty = #chatList == 0
  self:UpdateNoAnythingState(not isInTeam and isChatListEmpty)
end

-- Original source @ChatTeam.lua, lines 367-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:UpdateNoAnythingState]
ChatTeam.UpdateNoAnythingState = function(self, state)
  if state then
    self:_RemoveNoAnythingContent()
    self.emptyContent = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtSlotForContent)
    local emptyContent = getfromweak(self.emptyContent)
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(emptyContent)
    local anchors = FAnchors()
    anchors.Minimum = FVector2D(0, 0)
    anchors.Maximum = FVector2D(1, 1)
    if canvasSlot then
      canvasSlot:SetAnchors(anchors)
      canvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
    end
    emptyContent:BP_SetText(Module.Chat.Config.Loc.ChatTeamNoAnything)
    emptyContent:BP_SetTypeWithParam(1)
    emptyContent:Visible()
    self.isContentOwner = true
  else
    self:_RemoveNoAnythingContent()
  end
end

-- Original source @ChatTeam.lua, lines 394-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_RemoveNoAnythingContent]
ChatTeam.RemoveNoAnythingContent = function(self)
  self.emptyContent = nil
  if self.isContentOwner then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForContent)
  end
end

-- Original source @ChatTeam.lua, lines 401-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatTeam][string:_ClearNoAnythingContent]
ChatTeam.ClearNoAnythingContent = function(self)
  if self.isContentOwner then
    Facade.UIManager:ClearSubUIByParent(self, self._wtSlotForContent)
  end
end

return ChatTeam
