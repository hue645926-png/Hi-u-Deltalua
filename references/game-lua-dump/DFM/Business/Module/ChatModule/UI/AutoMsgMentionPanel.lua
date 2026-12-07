-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel
-- Debug sources: @AutoMsgMentionPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AutoMsgMentionPanel = {}

-- Original source @AutoMsgMentionPanel.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel][string:OnClose].<upvalue:log>
AutoMsgMentionPanel.OnClose = function(...)
  print("[AutoMsgMentionPanel]", ...)
end

-- Original source @AutoMsgMentionPanel.lua, lines 22-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel][string:Ctor]
AutoMsgMentionPanel.Ctor = function(self)
  log("AutoMsgMentionPanel:Ctor")
  self._wtMaxChatHistoryCount = 4
  self.localChatHistoryCount = self._wtMaxChatHistoryCount
  self._wtContents = {
    0,
    0,
    0,
    0
  }
  self._wtTempMsgHistorySB = self:Wnd("TempMsgHistorySB", UIScrollBox)
  for i = 1, self.localChatHistoryCount do
    self._wtContents[i] = self:Wnd("RichTextBlock_" .. i, UITextBlock)
    self._wtContents[i]:SetText("")
  end
  self._wtTempMsgHistorySB:Collapsed()
  self:AddLuaEvent(Server.ChatServer.evtChatDSUpdated, self._OnChatDSUpdated, self)
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Default)
end

-- Original source @AutoMsgMentionPanel.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel][string:OnInitExtraData]
AutoMsgMentionPanel.OnInitExtraData = function(self, ...)
  log("AutoMsgMentionPanel:OnInitExtraData")
end

-- Original source @AutoMsgMentionPanel.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel][string:OnOpen]
AutoMsgMentionPanel.OnOpen = function(self)
  log("AutoMsgMentionPanel:OnOpen")
end

-- Original source @AutoMsgMentionPanel.lua, lines 50-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel][string:OnClose]
AutoMsgMentionPanel.OnClose__L50_57 = function(self)
  log("AutoMsgMentionPanel:OnClose")
  self:RemoveAllLuaEvent()
  if self._msgHistoryTimerHandle then
    self._msgHistoryTimerHandle:Release()
    self._msgHistoryTimerHandle = nil
  end
end

-- Original source @AutoMsgMentionPanel.lua, lines 59-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel][string:_OnChatDSUpdated]
AutoMsgMentionPanel.OnChatDSUpdated = function(self, bRefreshMsgHistorySGB)
  log("AutoMsgMentionPanel:_OnChatDSUpdated")

  local function CollapseMsgHistorySGB()
    if self._wtTempMsgHistorySB and self._wtTempMsgHistorySB.Collapsed then
      self._wtTempMsgHistorySB:Collapsed()
    end
    if self._msgHistoryTimerHandle then
      self._msgHistoryTimerHandle:Release()
      self._msgHistoryTimerHandle = nil
    end
  end

  if bRefreshMsgHistorySGB then
    self:_RefreshHistoryMsgPanel()
    if self._msgHistoryTimerHandle then
      self._msgHistoryTimerHandle:Release()
    end
    self._msgHistoryTimerHandle = Timer:NewIns(6, 1)
    self._msgHistoryTimerHandle:AddListener(CollapseMsgHistorySGB)
    self._msgHistoryTimerHandle:Start()
  end
end

-- Original source @AutoMsgMentionPanel.lua, lines 86-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel][string:_RefreshHistoryMsgPanel]
AutoMsgMentionPanel.RefreshHistoryMsgPanel = function(self)
  log("Panel:_RefreshHistoryMsgPanel")
  self._wtTempMsgHistorySB:SetVisibility(ESlateVisibility.HitTestInvisible)
  local contentsNum = #Server.ChatServer.chatHistory
  if contentsNum >= self._wtMaxChatHistoryCount then
    for i = 1, self._wtMaxChatHistoryCount do
      local txtInfo = Server.ChatServer.chatHistory[#Server.ChatServer.chatHistory + i - self._wtMaxChatHistoryCount]
      self:SetSingleItemContent(txtInfo, i)
    end
  else
    for i = 1, contentsNum do
      local txtInfo = Server.ChatServer.chatHistory[i]
      self:SetSingleItemContent(txtInfo, i)
    end
    for i = contentsNum + 1, self._wtMaxChatHistoryCount do
      self._wtContents[i]:Collapsed()
      self._wtContents[i]:SetText("")
    end
  end
  self._wtTempMsgHistorySB:ScrollToEnd()
end

-- Original source @AutoMsgMentionPanel.lua, lines 118-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel][string:SetSingleItemContent]
AutoMsgMentionPanel.SetSingleItemContent = function(self, txtInfo, index)
  if txtInfo.msgType == ChatMsgType.TeamInvite then
    local dataValue = Module.Team.Field.GameTeamInviteViewModel:GetCacheData(txtInfo.mapIndex)
    local showTxt = ChatLogic.InGameInviteChatMsgMake(dataValue, true)
    self._wtContents[index]:SetText(showTxt)
    self._wtContents[index]:Visible()
    return
  end
  local senderId = txtInfo.senderId
  local senderName = txtInfo.senderName
  local content = txtInfo.content
  local showTxt = ""
  if txtInfo.msg.msg_type == ChatMsgType.PresetStr then
    content = ChatLogic.ResolvePresetChat(txtInfo.msg.preset_msg)
  end
  showTxt = self:GetInfoStyle_InGame(content, txtInfo.chatType, senderName, senderId)
  self._wtContents[index]:SetText(showTxt)
  self._wtContents[index]:Visible()
end

-- Original source @AutoMsgMentionPanel.lua, lines 139-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.AutoMsgMentionPanel][string:GetInfoStyle_InGame]
AutoMsgMentionPanel.GetInfoStyle_InGame = function(self, content, chatType, senderName, senderId)
  local showTxt = ""
  senderName = ChatLogic.GetPlayerName(senderId)
  senderName = ChatLogic.GetNameWithTeamPrefixInCommander(senderId, senderName, chatType == DSChatType.DSChatCamp)
  if chatType == DSChatType.DSChatCamp then
    showTxt = string.format("<customstyle color=\"Color_CampNPC\">%s：</>%s", senderName, content)
  else
    showTxt = string.format("<customstyle color=\"Color_Chat_Team\">%s：</>%s", senderName, content)
  end
  showTxt = ChatLogic.AddCommanderPrefix(senderId, showTxt, chatType == DSChatType.DSChatCamp)
  return showTxt
end

return AutoMsgMentionPanel
