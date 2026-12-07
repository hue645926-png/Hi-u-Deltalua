-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.ChatFriendList
-- Debug sources: @ChatFriendList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatFriendList = {}

-- Original source @ChatFriendList.lua, lines 10-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:Ctor]
ChatFriendList.Ctor = function(self)
  self._wtDFTabV3GroupBox = self:Wnd("WBP_DFTabV3GroupBox", UIWidgetBase)
  self._wtDFTabV3GroupBox:Event("OnTabIndexChanged", self._OnGroupBoxClicked, self)
  self._wtTxtEmpty = self:Wnd("DFTextBlock_291", UITextBlock)
  local fOnChangedCallbackIns = CreateCallBack(self._OnSearchTextChange, self)
  local fOnCommittedCallbackIns = CreateCallBack(self._OnSearchTextCommitted, self)
  local fOnRBtnClickCallbackIns, fOnGetPreTxtCallbackIns, fOnSavedTxtCallbackIns
  self._wtCommonInputBoxWithBtn = UIUtil.WndInputBoxWithBtn(self, "WBP_inputBox", -1, "", fOnChangedCallbackIns, fOnCommittedCallbackIns, fOnRBtnClickCallbackIns, fOnGetPreTxtCallbackIns, fOnSavedTxtCallbackIns)
  self._wtSGBFriendList = UIUtil.WndScrollGridBox(self, "ScrollGridBox_179", self._OnPlayerInfoGetItemCount, self._OnPlayerInfoProcessItemWidget)
  self._lastSelect = nil
  self._bFriend = true
  self.UpdateDelteTime = 5
  self._curSearchText = ""
  self._findList = {}
end

-- Original source @ChatFriendList.lua, lines 60-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:OnInitExtraData]
ChatFriendList.OnInitExtraData = function(self)
end

-- Original source @ChatFriendList.lua, lines 66-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:OnShowBegin]
ChatFriendList.OnShowBegin = function(self)
  loginfo("111")
  local text = Module.Chat.Config.Loc.ChatSearch
  local chatPlayer = Module.Chat.Field:GetNeedChatPlayerInfo()
  self._wtCommonInputBoxWithBtn.wtEditableTextBox:SetHintText(text)
  if chatPlayer then
    if Module.Friend:CheckIsFriend(chatPlayer.player_id) then
      self._wtDFTabV3GroupBox:SetTabIndex(0, true)
    else
      self._wtDFTabV3GroupBox:SetTabIndex(1, true)
    end
  else
    local friendUnred = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.PrivateChatFriend)
    local strangerUnred = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.PrivateChatStanger)
    if friendUnred <= 0 and 0 < strangerUnred then
      self._wtDFTabV3GroupBox:SetTabIndex(1, true)
    else
      self._wtDFTabV3GroupBox:SetTabIndex(0, true)
    end
  end
  self._wtSGBFriendList:Collapsed()
  self:OnPrivateUnreadNumChange()
  self:AddListeners()
  self:CreateTimer()
  self:_UpdatePlayerList()
end

-- Original source @ChatFriendList.lua, lines 106-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:OnHide]
ChatFriendList.OnHide = function(self)
  self:ClearTimer()
  self:RemoveAllLuaEvent()
  Server.FrontEndChatServer:ClearNewStrangers()
  Server.FrontEndChatServer:SetChatPlayerInfo(nil)
end

-- Original source @ChatFriendList.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:OnClose]
ChatFriendList.OnClose = function(self)
  loginfo("111")
end

-- Original source @ChatFriendList.lua, lines 117-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:CreateTimer]
ChatFriendList.CreateTimer = function(self)
  self:ClearTimer()
  self._timeHandle = Timer:NewIns(self.UpdateDelteTime, 0)
  self._timeHandle:AddListener(self._UpdatePlayerList, self)
  self._timeHandle:Start()
end

-- Original source @ChatFriendList.lua, lines 124-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:ClearTimer]
ChatFriendList.ClearTimer = function(self)
  if self._timeHandle then
    self._timeHandle:Release()
  end
end

-- Original source @ChatFriendList.lua, lines 134-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:AddListeners]
ChatFriendList.AddListeners = function(self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtRefreshPrivateList, self.OnRefreshPrivateList, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtPrivateUnreadNumChange, self.OnPrivateUnreadNumChange, self)
  self:AddLuaEvent(Module.Chat.Config.evtChatFriendListUpdate, self.OnChatFriendListUpdate, self)
  self:AddLuaEvent(Module.Chat.Config.evtChatStrangerListUpdate, self.OnChatStrangerListUpdate, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtBlackList, self.OnRefreshBlackList, self)
end

-- Original source @ChatFriendList.lua, lines 143-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:OnRefreshPrivateList]
ChatFriendList.OnRefreshPrivateList = function(self, playerId)
  local bFriend = Module.Friend:CheckIsFriend(playerId)
  if bFriend and self._lastSelect == 0 then
    self._wtSGBFriendList:RefreshVisibleItems()
  elseif not bFriend and self._lastSelect == 1 then
    self._wtSGBFriendList:RefreshVisibleItems()
  end
end

-- Original source @ChatFriendList.lua, lines 152-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_TryScrollToChatPlayer]
ChatFriendList.TryScrollToChatPlayer = function(self)
  local curChatPlayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
  if not curChatPlayerInfo then
    return
  end
  local needChatPlayer = Module.Chat.Field:GetNeedChatPlayerInfo()
  if needChatPlayer and needChatPlayer.player_id ~= curChatPlayerInfo.player_id then
    return
  end
  local playerId = curChatPlayerInfo.player_id
  local bFriend = Module.Friend:CheckIsFriend(playerId)
  if bFriend and self._lastSelect ~= 0 or not bFriend and self._lastSelect ~= 1 then
    return
  end
  self._wtSGBFriendList:RefreshAllItems()
  local playerList = self:_GetCurDisplayPlayerList()
  local _, k = table.find(playerList, function(v, _)
    return v.player_id == playerId
  end)
  if k then
    self._wtSGBFriendList:ScrollToItem(k - 1, false, true, 15.0, 0.5, false)
  end
end

-- Original source @ChatFriendList.lua, lines 178-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:OnPrivateUnreadNumChange]
ChatFriendList.OnPrivateUnreadNumChange = function(self)
  local friendUnred = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.PrivateChatFriend)
  local strangerUnred = Server.FrontEndChatServer:GetUnreadNumByChannel(ChatChannelType.PrivateChatStanger)
end

-- Original source @ChatFriendList.lua, lines 196-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:OnPlayerListUpdate]
ChatFriendList.OnPlayerListUpdate = function(self)
  local playerList = Module.Chat.Field.PrivateViewModel:GetPlayerList()
  if self._curSearchText ~= "" then
    self:_OnSearchTextChange(self._curSearchText)
    return
  end
  local chatPlayer = Module.Chat.Field:GetNeedChatPlayerInfo()
  if self._fetchUpdate and not chatPlayer then
    self._wtSGBFriendList:RefreshVisibleItems()
  else
    self._wtSGBFriendList:RefreshAllItems()
    local chatPlayer = Module.Chat.Field:GetNeedChatPlayerInfo()
    if chatPlayer then
      do
        local _, k = table.find(playerList, function(v, _)
          return v.player_id == chatPlayer.player_id
        end)
        if k then
          self._wtSGBFriendList:ScrollToItem(k - 1, false, true, 15.0, 0.5, false)
        end
      end
    end
  end
end

-- Original source @ChatFriendList.lua, lines 221-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:OnChatFriendListUpdate]
ChatFriendList.OnChatFriendListUpdate = function(self)
  self:OnPlayerListUpdate()
  self:_TryScrollToChatPlayer()
end

-- Original source @ChatFriendList.lua, lines 231-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:OnRefreshBlackList]
ChatFriendList.OnRefreshBlackList = function(self, blackList)
  local curChatPlayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
  if #blackList <= 0 then
    return
  end
  if not curChatPlayerInfo or not curChatPlayerInfo.player_id then
    return
  end
  for _, info in ipairs(blackList) do
    if info.player_id == curChatPlayerInfo.player_id then
      self:_UpdatePlayerList()
      Server.FrontEndChatServer:SetChatPlayerInfo(nil)
      return
    end
  end
end

-- Original source @ChatFriendList.lua, lines 250-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_OnPlayerInfoGetItemCount]
ChatFriendList.OnPlayerInfoGetItemCount = function(self)
  local playerList = self:_GetCurDisplayPlayerList()
  if table.isempty(playerList) then
    local emptyText = self._bFriend and Module.Chat.Config.Loc.NoFriend or Module.Chat.Config.Loc.NoStranger
    self._wtTxtEmpty:Visible()
    self._wtTxtEmpty:SetText(emptyText)
  else
    self._wtTxtEmpty:Collapsed()
  end
  return #playerList
end

-- Original source @ChatFriendList.lua, lines 263-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_OnPlayerInfoProcessItemWidget]
ChatFriendList.OnPlayerInfoProcessItemWidget = function(self, position, itemWidget)
  local playerList = self:_GetCurDisplayPlayerList()
  local info = playerList[position + 1]
  itemWidget:SetInfo(info, self._bFriend)
  local chatPlayer = Module.Chat.Field:GetNeedChatPlayerInfo()
  if chatPlayer and chatPlayer.player_id == info.player_id then
    itemWidget:_OnBtnClick()
    Module.Chat.Field:SetNeedChatPlayerInfo(nil)
  end
end

-- Original source @ChatFriendList.lua, lines 282-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_UpdatePlayerList]
ChatFriendList.UpdatePlayerList = function(self)
  if self._bFriend then
    self:_FetchFriendList(true)
  else
    self:_FetchStrangerList(true)
  end
end

-- Original source @ChatFriendList.lua, lines 290-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_OnGroupBoxClicked]
ChatFriendList.OnGroupBoxClicked = function(self, index)
  if self._lastSelect == index then
    local curChannel = index == 0 and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
    Module.Chat.Field:SetChannel(curChannel)
    Module.Chat.Config.evtFriendChatChannelChange:Invoke()
    return
  end
  self._lastSelect = index
  if index == 0 then
    self:_OnFriendCheckStateChanged()
  else
    self:_OnStrangerCheckStateChanged()
  end
end

-- Original source @ChatFriendList.lua, lines 308-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_OnSubTabSwitch]
ChatFriendList.OnSubTabSwitch = function(self)
  local chatPlayer = Module.Chat.Field:GetNeedChatPlayerInfo()
  self._wtCommonInputBoxWithBtn.wtEditableTextBox:SetText("")
  if not chatPlayer then
    Server.FrontEndChatServer:SetChatPlayerInfo(nil)
  end
  local selectedChannel = self._bFriend and ChatChannelType.PrivateChatFriend or ChatChannelType.PrivateChatStanger
  Module.Chat.Field:SetChannel(selectedChannel)
  Module.Chat.Config.evtFriendChatChannelChange:Invoke()
end

-- Original source @ChatFriendList.lua, lines 322-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_OnFriendCheckStateChanged]
ChatFriendList.OnFriendCheckStateChanged = function(self)
  self._bFriend = true
  self:_FetchFriendList()
  self:_OnSubTabSwitch()
end

-- Original source @ChatFriendList.lua, lines 329-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_OnStrangerCheckStateChanged]
ChatFriendList.OnStrangerCheckStateChanged = function(self)
  self._bFriend = false
  self:_FetchStrangerList()
  self:_OnSubTabSwitch()
end

-- Original source @ChatFriendList.lua, lines 336-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_FetchFriendList]
ChatFriendList.FetchFriendList = function(self, bUpdate)
  self._fetchUpdate = bUpdate
  self._wtSGBFriendList:Visible()
  Server.FrontEndChatServer:ReqFriendInfoList()
end

-- Original source @ChatFriendList.lua, lines 343-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_FetchStrangerList]
ChatFriendList.FetchStrangerList = function(self, bUpdate)
  self._fetchUpdate = bUpdate
  self._wtSGBFriendList:Visible()
  Server.FrontEndChatServer:ReqStrangerInfoList()
end

-- Original source @ChatFriendList.lua, lines 349-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_GetCurDisplayPlayerList]
ChatFriendList.GetCurDisplayPlayerList = function(self)
  local playerList = Module.Chat.Field.PrivateViewModel:GetPlayerList()
  if not table.isempty(self._findList) then
    playerList = self._findList
  end
  return playerList
end

-- Original source @ChatFriendList.lua, lines 358-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_OnSearchTextChange]
ChatFriendList.OnSearchTextChange = function(self, text)
  text = tostring(text)
  self._curSearchText = text
  if text == "" then
    self._findList = {}
    if self._bFriend then
      self:_FetchFriendList()
    else
      self:_FetchStrangerList()
    end
    return
  end
  local findList = {}
  local friendList = Module.Chat.Field.PrivateViewModel:GetFriendList()
  local strangerList = Module.Chat.Field.PrivateViewModel:GetStrangerList()
  local searchSource = self._bFriend and friendList or strangerList
  if searchSource then
    for _, info in ipairs(searchSource) do
      if string.find(info.nick_name, text) then
        table.insert(findList, info)
      end
    end
    self._findList = findList
    self._wtSGBFriendList:RefreshAllItems()
  end
end

-- Original source @ChatFriendList.lua, lines 386-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatFriendList][string:_OnSearchTextCommitted]
ChatFriendList.OnSearchTextCommitted = function(self, text, commitType)
end

return ChatFriendList
