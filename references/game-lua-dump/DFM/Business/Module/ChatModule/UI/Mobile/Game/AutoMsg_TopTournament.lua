-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament
-- Debug sources: @AutoMsg_TopTournament.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AutoMsg_TopTournament = {}

-- Original source @AutoMsg_TopTournament.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament][string:OnClose].<upvalue:log>
AutoMsg_TopTournament.OnClose = function(...)
  print("[AutoMsgMentionPanel]", ...)
end

-- Original source @AutoMsg_TopTournament.lua, lines 18-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament][string:Ctor]
AutoMsg_TopTournament.Ctor = function(self)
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
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_PrepareTime)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Settlement)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_CutScene)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_Operating3DUI)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_RescueSomeOne)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_ForbidFire)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_UseTelescope)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_PVEQuestPanelOnly)
  self:AddStateToInVisibleGameHudState(GameHUDState.GHS_SOLQuestOperation)
  self:AddLuaEvent(Server.ChatServer.evtChatDSUpdated, self._OnChatDSUpdated, self)
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Default)
end

-- Original source @AutoMsg_TopTournament.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament][string:OnInitExtraData]
AutoMsg_TopTournament.OnInitExtraData = function(self, ...)
  log("AutoMsgMentionPanel:OnInitExtraData")
end

-- Original source @AutoMsg_TopTournament.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament][string:OnOpen]
AutoMsg_TopTournament.OnOpen = function(self)
  log("AutoMsgMentionPanel:OnOpen")
end

-- Original source @AutoMsg_TopTournament.lua, lines 57-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament][string:OnClose]
AutoMsg_TopTournament.OnClose__L57_64 = function(self)
  log("AutoMsgMentionPanel:OnClose")
  self:RemoveAllLuaEvent()
  if self._msgHistoryTimerHandle then
    self._msgHistoryTimerHandle:Release()
    self._msgHistoryTimerHandle = nil
  end
end

-- Original source @AutoMsg_TopTournament.lua, lines 66-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament][string:_OnChatDSUpdated]
AutoMsg_TopTournament.OnChatDSUpdated = function(self, bRefreshMsgHistorySGB)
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

-- Original source @AutoMsg_TopTournament.lua, lines 93-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament][string:_RefreshHistoryMsgPanel]
AutoMsg_TopTournament.RefreshHistoryMsgPanel = function(self)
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

-- Original source @AutoMsg_TopTournament.lua, lines 125-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament][string:SetSingleItemContent]
AutoMsg_TopTournament.SetSingleItemContent = function(self, txtInfo, index)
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

-- Original source @AutoMsg_TopTournament.lua, lines 146-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Mobile.Game.AutoMsg_TopTournament][string:GetInfoStyle_InGame]
AutoMsg_TopTournament.GetInfoStyle_InGame = function(self, content, chatType, senderName, senderId)
  local showTxt = ""
  senderName = ChatLogic.GetPlayerName(senderId)
  if chatType == DSChatType.DSChatCamp then
    showTxt = string.format("<customstyle color=\"Color_CampNPC\">%s：</>%s", senderName, content)
  else
    showTxt = string.format("<customstyle color=\"Color_Chat_Team\">%s：</>%s", senderName, content)
  end
  showTxt = ChatLogic.AddCommanderPrefix(senderId, showTxt, chatType == DSChatType.DSChatCamp)
  return showTxt
end

return AutoMsg_TopTournament
