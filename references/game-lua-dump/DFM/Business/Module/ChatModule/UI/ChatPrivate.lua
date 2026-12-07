-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.ChatPrivate
-- Debug sources: @ChatPrivate.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatPrivate = {}

-- Original source @ChatPrivate.lua, lines 17-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:Ctor]
ChatPrivate.Ctor = function(self)
  self._wtTxtName = self:Wnd("TextBlock_111", UITextBlock)
  self._wtCheckBoxSetting = self:Wnd("CheckBox_1516", DFCommonCheckButtonOnly)
  self._wtCheckBoxSetting:Event("OnCheckedBoxStateChangedNative", self._OnSettingStateChanged, self)
  self._wtAddGameFriend = self:Wnd("Button_Game", DFCommonButtonOnly)
  self._wtAddGameFriend:Event("OnClicked", self._OnAddGameFriendClick, self)
  self._wtAddQQFriend = self:Wnd("Button_QQ", DFCommonButtonOnly)
  self._wtAddQQFriend:Event("OnClicked", self._OnAddQQFriendClick, self)
  self._wtAddWXFriend = self:Wnd("Button_WX", DFCommonButtonOnly)
  self._wtAddWXFriend:Event("OnClicked", self._OnAddWXFriendClick, self)
  self._wtBtnMention = self:Wnd("Button_mention", UIButton)
  self._wtBtnMention:Event("OnClicked", self._OnMentionBtnClick, self)
  self._wtBtnUnread = self:Wnd("Button_UnRead", UIButton)
  self._wtTxtUnread = self:Wnd("TextBlock_115", UITextBlock)
  self._wtBtnUnread:Event("OnClicked", self._OnUnreadBtnClick, self)
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "WaterfallScrollView", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtWaterFallList.OnScrolling:Add(CreateCPlusCallBack(self._OnScrolling, self))
  self._wtWaterFallList.OnReachBottom:Add(CreateCPlusCallBack(self._OnReachBottom, self))
  self._wtSlotForContent = self:Wnd("EmptySlot", UIWidgetBase)
  self._wtFriendMoment = self:Wnd("Achievement_Icon", UIImage)
  self._playerInfo = nil
  self._playerId = nil
  self._chatList = {}
  self._unreadNum = 0
  self._fetchChatCount = 0
  self._chatUIPosList = {}
  self._showUnreadBtn = false
  self._childTipUI = nil
end

-- Original source @ChatPrivate.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnInitExtraData]
ChatPrivate.OnInitExtraData = function(self, playerSimpleInfo)
  self._playerInfo = playerSimpleInfo
  self.playAnimCount = 1
end

-- Original source @ChatPrivate.lua, lines 70-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnShow]
ChatPrivate.OnShow = function(self)
  self._wtCheckBoxSetting:Collapsed()
  Module.Chat.Field:ResetChatTextHeight()
  self:_ChangeToEmpty()
  self._chatSetting = UClientChatSetting.Get(GetWorld())
  self:AddListeners()
  local info = Server.FrontEndChatServer:GetChatPlayerInfo()
  if info then
    self:OnChatFriendChange(info)
  end
  if DFMGameNotch:IsFoldDevice() and not self.statusHandle then
    self.statusHandle = DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self.OnFoldStatusChanged, self))
  end
end

-- Original source @ChatPrivate.lua, lines 87-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnHide]
ChatPrivate.OnHide = function(self)
  if self._UpdateSysAfterTranslated then
    self._UpdateSysAfterTranslated:CleanListeners()
    self._UpdateSysAfterTranslated = nil
  end
  if self._playerId then
    Server.FrontEndChatServer:SendPrivateReadIndex(self._playerId)
  end
  Module.Chat.Field:ResetLastChatVoice()
  self:RemoveAllLuaEvent()
  if self.statusHandle then
    DFMGameNotch.OnFoldStatusChanged:Remove(self.statusHandle)
    self.statusHandle = nil
  end
end

-- Original source @ChatPrivate.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnClose]
ChatPrivate.OnClose = function(self)
  self:_ClearNoAnythingContent()
end

-- Original source @ChatPrivate.lua, lines 111-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:AddListeners]
ChatPrivate.AddListeners = function(self)
  self._UpdateSysAfterTranslated = UpdateSysAfterTranslated:NewIns()
  self._UpdateSysAfterTranslated:AddListeners(self, self._wtWaterFallList, ChatChannelType.PrivateChatFriend)
  self:AddLuaEvent(Module.Chat.Config.evtFriendChatChannelChange, self.OnFriendChatChannelChange, self)
  self:AddLuaEvent(Module.Chat.Config.evtChatFriendModelChange, self.OnChatFriendChange, self)
  self:AddLuaEvent(Module.Chat.Config.evtPrivateMsgUpdateSucceed, self.OnPrivateMsgUpdateSucceed, self)
  self:AddLuaEvent(Module.Chat.Config.evtModelReceiveNewChatPrivate, self.OnReceiveNewChatPrivate, self)
  self:AddLuaEvent(Module.Chat.Config.evtModelChatRemoveSpeech, self.OnChatRemoveSpeech, self)
  self:AddLuaEvent(Module.Mail.Config.evtCloseTipUI, self.CloseTipUI, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtBlackList, self.OnRefreshBlackList, self)
end

-- Original source @ChatPrivate.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnFriendChatChannelChange]
ChatPrivate.OnFriendChatChannelChange = function(self)
  self._UpdateSysAfterTranslated:SetChannel(Module.Chat.Field:GetChannel())
end

-- Original source @ChatPrivate.lua, lines 128-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnChatFriendChange]
ChatPrivate.OnChatFriendChange = function(self, info)
  if self._playerId then
    Server.FrontEndChatServer:SendPrivateReadIndex(self._playerId)
  end
  Module.Chat.Field:ResetLastChatVoice()
  if not info then
    self._playerId = nil
    self:_ChangeToEmpty()
    return
  end
  self._playerId = info.player_id
  local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(self._playerId)
  playerInfo.season_lvl = info.season_level
  self._wtTxtName:Visible()
  self._wtTxtName:SetText(self:GetChatNameText(info))
  self:SetCommonMomentContent(playerInfo)
  self:UpdateNoAnythingState(false)
  self._wtWaterFallList:Visible()
  self:UpdateAddFriendBtn()
  self._wtCheckBoxSetting:Collapsed()
  self:FetchChatContent()
  Server.FrontEndChatServer:SendPrivateReadIndex(self._playerId)
end

-- Original source @ChatPrivate.lua, lines 156-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnPrivateMsgUpdateSucceed]
ChatPrivate.OnPrivateMsgUpdateSucceed = function(self, playerId)
  if playerId ~= self._playerId then
    return
  end
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @ChatPrivate.lua, lines 165-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnReceiveNewChatPrivate]
ChatPrivate.OnReceiveNewChatPrivate = function(self, playerId)
  if playerId ~= self._playerId then
    return
  end
  local chatList = Module.Chat.Field.PrivateMsgViewModel:GetChatListById(playerId)
  local chatMsg = chatList[#chatList]
  if self._chatSetting.bAutoPlayPrivate and chatMsg.msg_type == ChatMsgType.Voice then
    local lastChatVoice = Module.Chat.Field:GetLastChatVoice()
    if not lastChatVoice.isPlaying then
      Module.Chat.Field:SetLastChatVoice(#chatList, chatMsg.voice_data)
    end
  end
  self._wtWaterFallList:RefreshItemCount()
  local bScrollToEnd = self:ShouldScrollToEnd()
  if bScrollToEnd then
    self:_ScrollToEnd()
    self._unreadNum = 0
  elseif chatMsg.sender_id == Server.AccountServer:GetPlayerId() then
    self:_OnUnreadBtnClick()
  else
    self._unreadNum = self._unreadNum + 1
    self:_UpdateUnreadBtnState()
  end
end

-- Original source @ChatPrivate.lua, lines 196-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnChatRemoveSpeech]
ChatPrivate.OnChatRemoveSpeech = function(self, playerIdList)
  local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(self._playerId)
  if playerInfo and table.contains(playerIdList, playerInfo.player_id) then
    self:FetchChatContent()
  end
end

-- Original source @ChatPrivate.lua, lines 203-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:CloseTipUI]
ChatPrivate.CloseTipUI = function(self)
  if self._childTipUI then
    Facade.UIManager:CloseUI(self._childTipUI)
  end
end

-- Original source @ChatPrivate.lua, lines 209-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnRefreshBlackList]
ChatPrivate.OnRefreshBlackList = function(self, blackList)
  if #blackList <= 0 or not self._playerId then
    return
  end
  for _, info in ipairs(blackList) do
    if info.player_id == self._playerId then
      self:_ChangeToEmpty()
      return
    end
  end
end

-- Original source @ChatPrivate.lua, lines 222-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_OnMentionBtnClick]
ChatPrivate.OnMentionBtnClick = function(self)
end

-- Original source @ChatPrivate.lua, lines 225-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_OnGetItemCount]
ChatPrivate.OnGetItemCount = function(self)
  if self._playerId == nil then
    return 0
  end
  local chatList = Module.Chat.Field.PrivateMsgViewModel:GetChatListById(self._playerId)
  return #chatList
end

-- Original source @ChatPrivate.lua, lines 234-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_OnProcessItemWidget]
ChatPrivate.OnProcessItemWidget = function(self, position, widget)
  if position <= 0 then
    return
  end
  local chatList = Module.Chat.Field.PrivateMsgViewModel:GetChatListById(self._playerId)
  local lastChatMsg = not table.isempty(chatList) and chatList[1]
  if chatList[position - 1] then
    lastChatMsg = chatList[position - 1]
  end
  local chatMsg = chatList[position]
  if chatMsg then
    if chatMsg.msg_type and chatMsg.msg_type ~= ChatMsgType.Voice and not chatMsg.showText then
      chatMsg.showText = ChatLogic.CombineTextAndEmoji(chatMsg)
    end
    local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(self._playerId)
    local sendPlayerInfo = chatMsg.sender_id == Server.AccountServer:GetPlayerId() and self:BuildPlayerInfo() or playerInfo
    widget:SetInfo(chatMsg, sendPlayerInfo, lastChatMsg, position)
    self._chatUIPosList[position] = widget
  end
end

-- Original source @ChatPrivate.lua, lines 260-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_OnScrolling]
ChatPrivate.OnScrolling = function(self)
  self._showUnreadBtn = true
  self:_UpdateUnreadBtnState()
  loginfo("Chat waterfall _OnScrolling,showUnreadBtn:", self._showUnreadBtn)
end

-- Original source @ChatPrivate.lua, lines 267-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_OnReachBottom]
ChatPrivate.OnReachBottom = function(self)
  self._showUnreadBtn = false
  self:_UpdateUnreadBtnState()
  loginfo("Chat waterfall _OnReachBottom,showUnreadBtn:", self._showUnreadBtn)
end

-- Original source @ChatPrivate.lua, lines 279-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_OnAddWXFriendClick]
ChatPrivate.OnAddWXFriendClick = function(self)
  Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.CommingSoon)
end

-- Original source @ChatPrivate.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_OnAddGameFriendClick]
ChatPrivate.OnAddGameFriendClick = function(self)
  Module.Friend:AddFriend(self._playerId, FriendApplySource.PrivateChatApply, nil, nil, nil, self._playerInfo.plat_id)
end

-- Original source @ChatPrivate.lua, lines 288-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_OnUnreadBtnClick]
ChatPrivate.OnUnreadBtnClick = function(self)
  self._wtWaterFallList:EndInertialScrolling()
  self:_ScrollToEnd()
  self._unreadNum = 0
  self._wtBtnUnread:Collapsed()
  self._showUnreadBtn = false
end

-- Original source @ChatPrivate.lua, lines 296-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:OnFoldStatusChanged]
ChatPrivate.OnFoldStatusChanged = function(self)
  if not self._playerId or self._playerId == nil then
    return
  end
  self._wtWaterFallList:RefreshItemCount()
  self:_ScrollToEnd()
end

-- Original source @ChatPrivate.lua, lines 308-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:UpdateAddFriendBtn]
ChatPrivate.UpdateAddFriendBtn = function(self)
  self._wtAddQQFriend:Collapsed()
  self._wtAddWXFriend:Collapsed()
  self._wtAddGameFriend:Collapsed()
  if not Module.Friend:CheckIsFriend(self._playerId) then
    self._wtAddGameFriend:SelfHitTestInvisible()
    return
  end
  local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(self._playerId)
  local friendType = playerInfo.friend_type or FriendType.GameFriend
  if friendType == FriendType.OpenGameFriend then
    return
  elseif friendType == FriendType.OpenFriend then
    self._wtAddGameFriend:SelfHitTestInvisible()
  elseif friendType == FriendType.GameFriend then
    local platform = Server.SDKInfoServer:GetChannel()
    if platform == 1 then
      self._wtAddWXFriend:SelfHitTestInvisible()
    elseif platform == 2 then
      self._wtAddQQFriend:SelfHitTestInvisible()
    elseif platform == 3 then
      self._wtAddWXFriend:SelfHitTestInvisible()
      self._wtAddQQFriend:SelfHitTestInvisible()
    end
  end
end

-- Original source @ChatPrivate.lua, lines 338-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:FetchChatContent]
ChatPrivate.FetchChatContent = function(self)
  self._fetchChatCount = (self._fetchChatCount + 1) % 100
  local curFetchConut = self._fetchChatCount

  local function onChatListRes(chatList)
    if curFetchConut ~= self._fetchChatCount then
      return
    end
    self._wtWaterFallList:RefreshItemCount()
  end

  local bFriend = Module.Friend:CheckIsFriend(self._playerId)
  Server.FrontEndChatServer:ReqPrivateChannelChatList(self._playerId, onChatListRes, bFriend)
end

-- Original source @ChatPrivate.lua, lines 351-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:ShouldScrollToEnd]
ChatPrivate.ShouldScrollToEnd = function(self)
  return not self._showUnreadBtn
end

-- Original source @ChatPrivate.lua, lines 359-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_ScrollToEnd]
ChatPrivate.ScrollToEnd = function(self)
  local chatList = Module.Chat.Field.PrivateMsgViewModel:GetChatListById(self._playerId)
  local index = #chatList
  if index == 0 then
    return
  end
  self._wtWaterFallList:ScrollToEndByIndex(index)
end

-- Original source @ChatPrivate.lua, lines 371-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_UpdateUnreadBtnState]
ChatPrivate.UpdateUnreadBtnState = function(self)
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

-- Original source @ChatPrivate.lua, lines 392-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:UpdateAddOneVisible]
ChatPrivate.UpdateAddOneVisible = function(self)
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
  local chatList = Module.Chat.Field.PrivateMsgViewModel:GetChatListById(self._playerId)
  local lastUI
  for _, ui in ipairs(sortList) do
    local position = ui:GetPosition()
    if chatList[position - 1] then
      local lastChatMsg = chatList[position - 1]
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

-- Original source @ChatPrivate.lua, lines 427-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_OnSettingStateChanged]
ChatPrivate.OnSettingStateChanged = function(self, bChecked)
  if bChecked then
    local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(self._playerId)
    local info = {
      player_id = playerInfo.player_id,
      nick_name = playerInfo.nick_name,
      gender = playerInfo.gender,
      level = playerInfo.level,
      pic_url = playerInfo.pic_url,
      safehouse_degree = playerInfo.safehouse_degree or 0,
      sol_rank_attended = playerInfo.sol_rank_attended,
      sol_rank_score = playerInfo.sol_rank_score,
      mp_rank_attended = playerInfo.mp_rank_attended,
      mp_rank_score = playerInfo.mp_rank_score,
      sol_attended = playerInfo.sol_attended,
      mp_attended = playerInfo.mp_attended
    }
    
    local function f()
      Timer.DelayCall(0.2, function()
        self._wtCheckBoxSetting:SetIsChecked(false)
      end)
    end
    
    local function fOnLoadFinCallback(uiIns)
      uiIns:SetCallback(f, self)
      self._childTipUI = uiIns
    end
    
    local btnTbl = {
      HeadButtonType.AddFriend,
      HeadButtonType.InviteAppTeam,
      HeadButtonType.PlayerInformat,
      HeadButtonType.AddBlack,
      HeadButtonType.Report
    }
    ChatLogic.SetRankDataForCommonTips(info)
    self:AddCreateCommonTipTask(fOnLoadFinCallback, info, btnTbl)
  end
end

-- Original source @ChatPrivate.lua, lines 468-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:AddCreateCommonTipTask]
ChatPrivate.AddCreateCommonTipTask = function(self, fOnLoadFinCallback, info, btnTbl)
  if not self.mMiliTaryReqCount then
    self.mMiliTaryReqCount = 0
  end
  self.mMiliTaryReqCount = (self.mMiliTaryReqCount + 1) % 100
  local count = self.mMiliTaryReqCount

  local function OnCSGetMilitaryTagCallback(tag)
    if count ~= self.mMiliTaryReqCount then
      return
    end
    info.military_tag = tag
    Module.CommonWidget:CreateTipsPlayer(fOnLoadFinCallback, info, self._wtCheckBoxSetting, btnTbl, FriendApplySource.PrivateChatApply, TeamInviteSource.FromWorldChat)
  end

  Server.FrontEndChatServer:ReqPlayerMilitaryTag(OnCSGetMilitaryTagCallback, info.player_id)
end

-- Original source @ChatPrivate.lua, lines 490-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_ChangeToEmpty]
ChatPrivate.ChangeToEmpty = function(self)
  self._wtAddQQFriend:Collapsed()
  self._wtAddWXFriend:Collapsed()
  self._wtAddGameFriend:Collapsed()
  self._wtCheckBoxSetting:Collapsed()
  self._wtTxtName:Collapsed()
  self._wtFriendMoment:Collapsed()
  if self.playAnimCount > 0 then
    self:UpdateNoAnythingState(true)
    self.playAnimCount = self.playAnimCount - 1
  end
  self._wtWaterFallList:Collapsed()
  self._wtBtnUnread:Collapsed()
end

-- Original source @ChatPrivate.lua, lines 506-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:BuildPlayerInfo]
ChatPrivate.BuildPlayerInfo = function(self)
  local playerSimpleInfo = {
    player_id = Server.AccountServer:GetPlayerId(),
    nick_name = Server.RoleInfoServer.nickName,
    pic_url = Server.RoleInfoServer.picUrl,
    custom_mpLevel = Server.RoleInfoServer.accountLevel,
    custom_solLevel = Server.RoleInfoServer.seasonLevel,
    gender = Server.RoleInfoServer.gender,
    safehouse_degree = 0,
    sol_rank_attended = Server.RankingServer:GetHasAttended(),
    sol_rank_score = Server.RankingServer:GetRankScore(),
    mp_rank_attended = Server.TournamentServer:GetHasAttended(),
    mp_rank_score = Server.TournamentServer:GetRankScore(),
    title = Server.RoleInfoServer.titleId,
    rank_title_adcode = Server.RoleInfoServer.titleAdcode,
    rank_title_rank_no = Server.RoleInfoServer.titleRankNo,
    roll_battlepass_level = Server.RoleInfoServer:GetRollBattlepassLevel()
  }
  ChatLogic.InitPlayerLevelInfo(playerSimpleInfo)
  local DynamicLogic = require("DFM.Business.Module.FriendModule.Logic.DynamicLogic")
  local selfDynamicData = DynamicLogic.GetSelectDynamicData()
  if selfDynamicData and selfDynamicData.MomentTypeID then
    playerSimpleInfo.mounted_moment_type_id = selfDynamicData.MomentTypeID
  end
  return playerSimpleInfo
end

-- Original source @ChatPrivate.lua, lines 535-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:GetChatNameText]
ChatPrivate.GetChatNameText = function(self, chatInfo)
  local chatNameText = chatInfo.nick_name
  if Module.Chat.Field:GetChannel() == ChatChannelType.PrivateChatFriend then
    local remarkName = Server.FriendServer:GetFriendRemarkById(chatInfo.player_id)
    if remarkName ~= "" then
      chatNameText = ChatLogic.FullRemarkNameText(chatNameText, remarkName)
    end
  end
  return chatNameText
end

-- Original source @ChatPrivate.lua, lines 548-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:UpdateNoAnythingState]
ChatPrivate.UpdateNoAnythingState = function(self, state)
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
    emptyContent:BP_SetText(Module.Chat.Config.Loc.ChatPrivateNoAnything)
    emptyContent:BP_SetTypeWithParam(1)
    emptyContent:SetRenderTranslation(FVector2D(0, -75))
    emptyContent:Visible()
    self.isContentOwner = true
  else
    self:_RemoveNoAnythingContent()
  end
end

-- Original source @ChatPrivate.lua, lines 572-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_RemoveNoAnythingContent]
ChatPrivate.RemoveNoAnythingContent = function(self)
  self.emptyContent = nil
  if self.isContentOwner then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForContent)
  end
end

-- Original source @ChatPrivate.lua, lines 579-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:_ClearNoAnythingContent]
ChatPrivate.ClearNoAnythingContent = function(self)
  if self.isContentOwner then
    Facade.UIManager:ClearSubUIByParent(self, self._wtSlotForContent)
  end
end

-- Original source @ChatPrivate.lua, lines 587-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatPrivate][string:SetCommonMomentContent]
ChatPrivate.SetCommonMomentContent = function(self, playerInfo)
  if playerInfo.mounted_moment_type_id then
    local momentImgPath = Module.Friend:GetIconPathByMomentTypeId(playerInfo.mounted_moment_type_id)
    if momentImgPath then
      self._wtFriendMoment:AsyncSetImagePath(momentImgPath, false)
      self._wtFriendMoment:Visible()
    else
      self._wtFriendMoment:Collapsed()
    end
  else
    self._wtFriendMoment:Collapsed()
  end
end

return ChatPrivate
