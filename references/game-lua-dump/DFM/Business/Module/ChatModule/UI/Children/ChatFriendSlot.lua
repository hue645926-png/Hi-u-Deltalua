-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot
-- Debug sources: @ChatFriendSlot.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatFriendSlot = {}

-- Original source @ChatFriendSlot.lua, lines 11-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:Ctor]
ChatFriendSlot.Ctor = function(self)
  self._wtTextName = self:Wnd("TextBlock_01", UITextBlock)
  self._wtTextState = self:Wnd("TextBlock", UITextBlock)
  self._wtPlayerIcon = self:Wnd("WBP_CommonHeadIcon", CommonHeadIcon)
  self._wtBtn = self:Wnd("Button_513", UIButton)
  self._wtBtn:Event("OnClicked", self._OnBtnClick, self)
  self._wtRedDot = self:Wnd("WBP_CommonPoint_V1", UIWidgetBase)
  self._wtCompSelected = self:Wnd("WBP_SlotCompSelected", UIWidgetBase)
  self._wtCommonFlatRank = self:Wnd("WBP_Common_SmallFlatRank_C_0", UIWidgetBase)
  self._wtFriendMoment = self:Wnd("Achievement_Icon", UIImage)
  self._WtDFCanvasPanel_0 = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._state = nil
  self._playerId = nil
end

-- Original source @ChatFriendSlot.lua, lines 32-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:OnInitExtraData]
ChatFriendSlot.OnInitExtraData = function(self)
end

-- Original source @ChatFriendSlot.lua, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:OnOpen]
ChatFriendSlot.OnOpen = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtLastChatFriendSelectedNo, self._OnLastChatFriendSelectedNo, self)
  self:AddLuaEvent(Module.Chat.Config.evtChatFriendModelChange, self._OnChatFriendChange, self)
end

-- Original source @ChatFriendSlot.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:OnClose]
ChatFriendSlot.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ChatFriendSlot.lua, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:_OnLastChatFriendSelectedNo]
ChatFriendSlot.OnLastChatFriendSelectedNo = function(self, playerId)
  if playerId == self._playerId then
    self:SetSelected(false)
  end
end

-- Original source @ChatFriendSlot.lua, lines 55-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:_OnChatFriendChange]
ChatFriendSlot.OnChatFriendChange = function(self, info)
  if info and info.player_id == self._playerId then
    self:SetSelected(true)
  end
end

-- Original source @ChatFriendSlot.lua, lines 61-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:_OnBtnClick]
ChatFriendSlot.OnBtnClick = function(self)
  local lastChatplayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
  if lastChatplayerInfo and lastChatplayerInfo.player_id == self._playerId then
    return
  elseif lastChatplayerInfo then
    Module.Chat.Config.evtLastChatFriendSelectedNo:Invoke(lastChatplayerInfo.player_id)
  end
  local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(self._playerId)
  Server.FrontEndChatServer:SetChatPlayerInfo(playerInfo)
  self:SetSelected(true)
  self._wtRedDot:Collapsed()
end

-- Original source @ChatFriendSlot.lua, lines 78-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:SetInfo]
ChatFriendSlot.SetInfo = function(self, info, bFriend)
  self._playerId = info.player_id
  self._bFriend = bFriend
  local width, nick_clamp = StringUtil.GetShowWidth(info.nick_name, 10)
  local isFriend = Server.FriendServer:CheckIsFriend(self._playerId)
  local remarkName = Server.FriendServer:GetFriendRemarkById(self._playerId)
  if isFriend and remarkName ~= "" then
    remarkName = ChatLogic.FullRemarkNameText(nick_clamp, remarkName)
    width, nick_clamp = StringUtil.GetShowWidth(remarkName, 10)
  end
  if 14 < width then
    self._wtTextName:SetText(nick_clamp .. "...")
  elseif isFriend and remarkName ~= "" then
    self._wtTextName:SetText(remarkName)
  else
    self._wtTextName:SetText(info.nick_name)
  end
  local playerInfo = info
  self._wtPlayerIcon:InitPortrait(playerInfo, HeadIconType.HeadNore)
  self._state = Module.Social:GetOnlinePlayerStateFromStateCode(info.state)
  local curChatPlayer = Server.FrontEndChatServer:GetChatPlayerInfo()
  if curChatPlayer and curChatPlayer.player_id == info.player_id then
    self:SetSelected(true)
  else
    self:SetSelected(false)
  end
  self:RefreshRedDot()
  local curChatplayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
  if curChatplayerInfo and self._playerId == curChatplayerInfo.player_id then
    Module.Chat.Config.evtFriendStateUpdate:Invoke(playerInfo)
  end
  self:SetCommonFlatRankContent(info)
  self:SetCommonMomentContent(info)
end

-- Original source @ChatFriendSlot.lua, lines 125-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:SetSelected]
ChatFriendSlot.SetSelected = function(self, bSelected)
  bSelected = setdefault(bSelected, false)
  local idx = 0
  local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(self._playerId)
  if self._state == GlobalPlayerStateEnums.EPlayerState_InMatch or self._state == GlobalPlayerStateEnums.EPlayerState_InTeam and playerInfo.member_num > 1 then
    idx = 1
    if self._state == GlobalPlayerStateEnums.EPlayerState_InMatch then
      self._wtTextState:SetText(Module.Chat.Config.Loc.InMatch)
    else
      idx = 0
      self._wtTextState:SetText(Module.Chat.Config.Loc.InTeam)
    end
  elseif self._state == GlobalPlayerStateEnums.EPlayerState_Offline then
    idx = 2
    self._wtTextState:SetText(Module.Chat.Config.Loc.OffLine)
  else
    idx = 0
    self._wtTextState:SetText(Module.Chat.Config.Loc.OnLine)
  end
  self._wtTextState:SetColorAndOpacity(Module.Social:GetPlayerStateColor(self._state))
  self:SetCppValue("Set_Type", idx)
  self:BP_SetType()
  if bSelected then
    self._wtCompSelected:Visible()
  else
    self._wtCompSelected:Collapsed()
  end
end

-- Original source @ChatFriendSlot.lua, lines 164-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:RefreshRedDot]
ChatFriendSlot.RefreshRedDot = function(self)
  local chatInfo = Server.FrontEndChatServer:GetPrivateChatSummary(self._playerId, self._bFriend)
  local unReadNum = chatInfo and chatInfo.unread_msg_num or 0
  if 0 < unReadNum then
    self._wtRedDot:HitTestInvisible()
  else
    self._wtRedDot:Collapsed()
  end
end

-- Original source @ChatFriendSlot.lua, lines 175-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:SetCommonFlatRankContent]
ChatFriendSlot.SetCommonFlatRankContent = function(self, playerInfo)
  self._WtDFCanvasPanel_0:Visible()
  ChatLogic.ChatSetCommonFlatRankContent(playerInfo, self._wtCommonFlatRank)
end

-- Original source @ChatFriendSlot.lua, lines 180-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatFriendSlot][string:SetCommonMomentContent]
ChatFriendSlot.SetCommonMomentContent = function(self, playerInfo)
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

return ChatFriendSlot
