-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.ChatWorld
-- Debug sources: @ChatWorld.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatWorld = {}

-- Original source @ChatWorld.lua, lines 16-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:Ctor]
ChatWorld.Ctor = function(self)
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

-- Original source @ChatWorld.lua, lines 48-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:OnShow]
ChatWorld.OnShow = function(self)
  Module.Chat.Field:ResetChatTextHeight()
  Module.Chat:ReqWorldChannelChat()
  self._chatSetting = UClientChatSetting.Get(GetWorld())
  Module.Chat.Field:SetChannel(ChatChannelType.WorldChat)
  self:FetchChatContent()
  Module.Chat:StartReqWorldChat("WorldChannel")
  self:AddLuaEvent(Module.Chat.Config.evtReceiveNewWorldChatGroup, self.OnReceiveNewChatGroup, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtReceiveNewAt, self._OnReceiveNewAt, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtWorldChatRemoveSpeech, self.OnWorldChatRemoveSpeech, self)
  self._UpdateSysAfterTranslated = UpdateSysAfterTranslated:NewIns()
  self._UpdateSysAfterTranslated:AddListeners(self, self._wtWaterFallList, ChatChannelType.WorldChat)
  if DFMGameNotch:IsFoldDevice() and not self.statusHandle then
    self.statusHandle = DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self.OnFoldStatusChanged, self))
  end
end

-- Original source @ChatWorld.lua, lines 68-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:OnHide]
ChatWorld.OnHide = function(self)
  if self._UpdateSysAfterTranslated then
    self._UpdateSysAfterTranslated:CleanListeners()
    self._UpdateSysAfterTranslated = nil
  end
  Module.Chat:StopReqWorldChat("WorldChannel")
  self:RemoveAllLuaEvent()
  Module.Chat.Field:SetWorldChannelUIins(nil)
  Module.Chat.Field:ResetLastChatVoice()
  Server.FrontEndChatServer:ClearAtChatMsg(ChatChannelType.WorldChat)
  if self.statusHandle then
    DFMGameNotch.OnFoldStatusChanged:Remove(self.statusHandle)
    self.statusHandle = nil
  end
end

-- Original source @ChatWorld.lua, lines 86-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:OnClose]
ChatWorld.OnClose = function(self)
end

-- Original source @ChatWorld.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_OnGetBreakChildRecursiveLifeToggle]
ChatWorld.OnGetBreakChildRecursiveLifeToggle = function(self, uiState)
  return true
end

-- Original source @ChatWorld.lua, lines 98-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:OnReceiveNewChatGroup]
ChatWorld.OnReceiveNewChatGroup = function(self, channel, num, bSlow)
  num = setdefault(num, 1)
  bSlow = setdefault(bSlow, false)
  if channel ~= ChatChannelType.WorldChat then
    return
  end
  local chatMsg, indexPos = Module.Chat.Field.WorldViewModel:GetLatestMsg()
  self._chatSetting = UClientChatSetting.Get(GetWorld())
  if self._chatSetting and self._chatSetting.bAutoPlayWorld and chatMsg.content.msg_type == ChatMsgType.Voice then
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

-- Original source @ChatWorld.lua, lines 141-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_OnReceiveNewAt]
ChatWorld.OnReceiveNewAt = function(self, channel, chatMsgList)
  if channel == ChatChannelType.WorldChat then
    self._wtBtnMention:Visible()
  end
end

-- Original source @ChatWorld.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:OnWorldChatRemoveSpeech]
ChatWorld.OnWorldChatRemoveSpeech = function(self, playerIdList)
  self:FetchChatContent()
end

-- Original source @ChatWorld.lua, lines 153-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_OnGetItemCount]
ChatWorld.OnGetItemCount = function(self)
  local chatList = Module.Chat.Field.WorldViewModel:GetChatList()
  return #chatList
end

-- Original source @ChatWorld.lua, lines 159-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_OnProcessItemWidget]
ChatWorld.OnProcessItemWidget = function(self, position, widget)
  if position <= 0 then
    return
  end
  local chatList = Module.Chat.Field.WorldViewModel:GetChatList()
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

-- Original source @ChatWorld.lua, lines 180-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_OnScrolling]
ChatWorld.OnScrolling = function(self)
  self._showUnreadBtn = true
  self:_UpdateUnreadBtnState()
  loginfo("Chat waterfall _OnScrolling,showUnreadBtn:", self._showUnreadBtn)
end

-- Original source @ChatWorld.lua, lines 187-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_OnReachBottom]
ChatWorld.OnReachBottom = function(self)
  self._showUnreadBtn = false
  if not self:IsLastItemSlightlyVisible(self._wtWaterFallList, 1) then
    self._showUnreadBtn = true
  end
  self:_UpdateUnreadBtnState()
  loginfo("Chat waterfall _OnReachBottom,showUnreadBtn:", self._showUnreadBtn)
end

-- Original source @ChatWorld.lua, lines 197-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_OnMentionBtnClick]
ChatWorld.OnMentionBtnClick = function(self)
  local atChatMsg = Server.FrontEndChatServer:GetAtChatMsgByChannel(ChatChannelType.WorldChat)
  if atChatMsg[1] then
    local index = atChatMsg[1].index
    if 0 < index then
      self._wtWaterFallList:ScrollToIndex(index)
      Server.FrontEndChatServer:RemoveFirstAt(ChatChannelType.WorldChat)
      if table.isempty(atChatMsg) then
        self._wtBtnMention:Collapsed()
      end
    end
  end
end

-- Original source @ChatWorld.lua, lines 212-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_OnUnreadBtnClick]
ChatWorld.OnUnreadBtnClick = function(self)
  self._wtWaterFallList:EndInertialScrolling()
  self:_ScrollToEnd()
  self._unreadNum = 0
  self._wtBtnUnread:Collapsed()
  self._showUnreadBtn = false
end

-- Original source @ChatWorld.lua, lines 220-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:OnFoldStatusChanged]
ChatWorld.OnFoldStatusChanged = function(self)
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @ChatWorld.lua, lines 232-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:FetchChatContent]
ChatWorld.FetchChatContent = function(self)
  Server.FrontEndChatServer:TriggerOpenChatWorldUI()
  local atChatMsg = Server.FrontEndChatServer:GetAtChatMsgByChannel(ChatChannelType.WorldChat)
  if not table.isempty(atChatMsg) then
    self._wtBtnMention:Visible()
  else
    self._wtBtnMention:Collapsed()
  end
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @ChatWorld.lua, lines 246-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:ShouldScrollToEnd]
ChatWorld.ShouldScrollToEnd = function(self)
  return not self._showUnreadBtn
end

-- Original source @ChatWorld.lua, lines 255-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_ScrollToEnd]
ChatWorld.ScrollToEnd = function(self)
  self:RemoveResidualScollEndTimer()
  local index = #Module.Chat.Field.WorldViewModel:GetChatList()
  if index == 0 then
    return
  end
  self._wtWaterFallList:ScrollToEndByIndex(index)
  self._lastIndex = index
end

-- Original source @ChatWorld.lua, lines 265-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_SlowScrollToEnd]
ChatWorld.SlowScrollToEnd = function(self, internal, index, total)
  if not self._bSlowScroll then
    return
  end
  local chatList = Module.Chat.Field.WorldViewModel:GetChatList()
  local curIndex = #chatList - total + index
  if curIndex < self._lastIndex or curIndex > #chatList or curIndex == 0 then
    return
  end
  self._wtWaterFallList:ScrollToEndByIndex(curIndex)
  self._lastIndex = curIndex
  self._timerHandle = Timer.DelayCall(internal, self._SlowScrollToEnd, self, internal, index + 1, total)
end

-- Original source @ChatWorld.lua, lines 280-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:RemoveResidualScollEndTimer]
ChatWorld.RemoveResidualScollEndTimer = function(self)
  if self._mScrollToEndTimer then
    self._mScrollToEndTimer:Stop()
    self._mScrollToEndTimer:Release()
    self._mScrollToEndTimer = nil
  end
end

-- Original source @ChatWorld.lua, lines 289-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:DelayScrollToEnd]
ChatWorld.DelayScrollToEnd = function(self)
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

-- Original source @ChatWorld.lua, lines 308-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:_UpdateUnreadBtnState]
ChatWorld.UpdateUnreadBtnState = function(self)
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

-- Original source @ChatWorld.lua, lines 329-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:UpdateAddOneVisible]
ChatWorld.UpdateAddOneVisible = function(self)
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
    local chatList = Module.Chat.Field.WorldViewModel:GetChatList()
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

-- Original source @ChatWorld.lua, lines 362-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:GetWidgetHeight]
ChatWorld.GetWidgetHeight = function(self, widget)
  if not widget then
    return nil
  end
  if widget.GetCachedGeometry then
    local geometry = widget:GetCachedGeometry()
    if geometry and geometry.GetLocalSize then
      local size = geometry:GetLocalSize()
      if size and size.Y and size.Y > 0 then
        return size.Y
      end
    end
  end
  if widget.GetDesiredSize then
    local size = widget:GetDesiredSize()
    if size and size.Y and size.Y > 0 then
      return size.Y
    end
  end
  return nil
end

-- Original source @ChatWorld.lua, lines 387-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatWorld][string:IsLastItemSlightlyVisible]
ChatWorld.IsLastItemSlightlyVisible = function(self, scrollView, minVisiblePx)
  if not scrollView then
    return false
  end
  local chatList = Module.Chat.Field.WorldViewModel:GetChatList()
  local itemCount = #chatList or 0
  if itemCount <= 0 then
    return false
  end
  local currentOffset = tonumber(scrollView:GetScrollOffset()) or 0
  local endOffset = tonumber(scrollView:GetScrollOffsetOfEnd()) or 0
  if endOffset <= 0 then
    return true
  end
  local lastItem = scrollView:GetItemByIndex(itemCount)
  local lastItemHeight = self:GetWidgetHeight(lastItem) or 120
  if not lastItemHeight or lastItemHeight <= 0 then
    return false
  end
  minVisiblePx = tonumber(minVisiblePx) or 1
  if minVisiblePx < 0 then
    minVisiblePx = 0
  elseif lastItemHeight < minVisiblePx then
    minVisiblePx = lastItemHeight
  end
  return currentOffset >= endOffset - lastItemHeight + minVisiblePx
end

return ChatWorld
