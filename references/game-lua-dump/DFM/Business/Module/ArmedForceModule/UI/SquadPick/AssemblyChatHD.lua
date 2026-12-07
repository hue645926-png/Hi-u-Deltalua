-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD
-- Debug sources: @AssemblyChatHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyChatHD = {}

-- Original source @AssemblyChatHD.lua, lines 108-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:Ctor]
AssemblyChatHD.Ctor = function(self)
  loginfo("AssemblyChatHD:Ctor")
  self._wtMsgOperationPanel = self:Wnd("MsgOperationPanel", UIWidgetBase)
  self._wtTxtInputPanel = self:Wnd("TxtInputPanel", UIWidgetBase)
  self._wtMsgInputTB = self:Wnd("MsgInputTB", UITextBlock)
  self._wtMsgHistoryPanel = self:Wnd("MsgHistoryPanel", UIWidgetBase)
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "WaterfallScrollView", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtChatChannelNameText = self:Wnd("ChatChannelName", UITextBlock)
  self._wtMsgInputTB.OnTextCommitted:Add(self._OnTextCommitted, self)
  self._wtMsgInputTB.OnTextChanged:Add(self._OnTextChanged, self)
  self.evtHideOperationPanel = LuaEvent:NewIns("AssemblyChatHD.evtHideOperationPanel")
  self.chatList = {}
  self.localSendFakeChatList = {}
  self.oldText = ""
  self.newMsgShowTime = 10
  self.preServerChatHistoryNum = 0
  self.historyNumInShowTime = 0
  self.maxNewMsgShowNum = 4
  self._wtMsgOperationPanel:SetVisibility(ESlateVisibility.Collapsed)
  self._wtMsgHistoryPanel:HitTestInvisible()
  self.bTest = IsInEditor() and false
  self.testChatHistory = {}
  self.uiName = "AssemblyChatHD"
  if IsHD() then
    self.navGroupContext = nil
  end
end

-- Original source @AssemblyChatHD.lua, lines 149-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:OnOpen]
AssemblyChatHD.OnOpen = function(self)
  loginfo("AssemblyChatHD:OnOpen")
  self:_BindEvent()
  self.bInOperation = false
  if self.bTest then
    loginfo("AssemblyChatHD:OnOpen, TEST MODE ON!")
    Timer.DelayCall(6, self.TestRecieveChat, self, 3.5)
  end
end

-- Original source @AssemblyChatHD.lua, lines 162-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_BindEvent]
AssemblyChatHD.BindEvent = function(self)
  self:AddLuaEvent(Server.ChatServer.evtChatDSUpdated, self._OnChatDSUpdated, self)
  self._gameHudOnGameHudStateChangedHandle = UGPGameHudDelegates.Get(GetGameInstance()).PostOnGameHudStateChanged:Add(self.OnGameHUDStateChanged, self)
  self._buttonUpHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._OnMouseButtonUp, self)
  self._buttonDownHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
end

-- Original source @AssemblyChatHD.lua, lines 172-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_UnbindEvent]
AssemblyChatHD.UnbindEvent = function(self)
  self:RemoveAllLuaEvent()
  if not UGPGameHudDelegates or not UGPGameHudDelegates.Get(GetGameInstance()) then
    return
  end
  if self._gameHudOnGameHudStateChangedHandle then
    UGPGameHudDelegates.Get(GetGameInstance()).PostOnGameHudStateChanged:Remove(self._gameHudOnGameHudStateChangedHandle)
    self._gameHudOnGameHudStateChangedHandle = nil
  end
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
    self._buttonDownHandle = nil
  end
end

-- Original source @AssemblyChatHD.lua, lines 197-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:OnHideBegin]
AssemblyChatHD.OnHideBegin = function(self)
  if IsHD() and self._gamepadCloseChatHandle then
    self:RemoveInputActionBinding(self._gamepadCloseChatHandle)
    self._gamepadCloseChatHandle = nil
  end
end

-- Original source @AssemblyChatHD.lua, lines 208-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:OnClose]
AssemblyChatHD.OnClose = function(self)
  loginfo("AssemblyChatHD:OnClose")
  self:_UnbindEvent()
end

-- Original source @AssemblyChatHD.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:OnGameHUDStateChanged]
AssemblyChatHD.OnGameHUDStateChanged = function(self)
end

-- Original source @AssemblyChatHD.lua, lines 218-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:ShowMsgOperationPanel]
AssemblyChatHD.ShowMsgOperationPanel = function(self)
  loginfo("AssemblyChatHD:ShowMsgOperationPanel")
  UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), self.uiName, true, false)
  self._wtMsgOperationPanel:SetVisibility(ESlateVisibility.Visible)
  self._wtMsgHistoryPanel:SelfHitTestInvisible()
  if IsHD() and not self._gamepadCloseChatHandle then
    self._gamepadCloseChatHandle = self:AddInputActionBinding("CloseChat", EInputEvent.IE_Pressed, self.HideMsgOperationPanel, self, EDisplayInputActionPriority.UI_Pop)
  end
  self._wtMsgInputTB:SetKeyboardFocus()
  self.bInOperation = true
  self:ShowMsgHistory()
  self:EnterActionBindState()
end

-- Original source @AssemblyChatHD.lua, lines 242-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:HideMsgOperationPanel]
AssemblyChatHD.HideMsgOperationPanel = function(self)
  loginfo("AssemblyChatHD:HideMsgOperationPanel")
  UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), self.uiName, false, false)
  self._wtMsgOperationPanel:SetVisibility(ESlateVisibility.Collapsed)
  self._wtMsgHistoryPanel:HitTestInvisible()
  self.bInOperation = false
  self._wtWaterFallList:ForceSetScrollBarVisible(false)
  self:_TempFixedScrollBar()
  self.evtHideOperationPanel:Invoke()
  self:ExitActionBindState()
  if IsHD() then
    if self._gamepadCloseChatHandle then
      self:RemoveInputActionBinding(self._gamepadCloseChatHandle)
      self._gamepadCloseChatHandle = nil
    end
    if self.navGroupContext then
      self.navGroupContext:RestoreFocus()
      self.navGroupContext = nil
    end
  end
end

-- Original source @AssemblyChatHD.lua, lines 271-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:EnterActionBindState]
AssemblyChatHD.EnterActionBindState = function(self)
  if not InGameController then
    self._wtMsgInputTB:SetHintText("")
    return
  end
  local isMpMode = InGameController:Get():IsMPMode() or InGameController:Get():GetGamePlayerMode() == EDFMGamePlayMode.GamePlayMode_Conquest
  if not isMpMode then
    self._wtMsgInputTB:SetHintText("")
    return
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  self._tabClickHandler = inputMonitor:AddDisplayActionBinding("MainTabView", EInputEvent.IE_Pressed, self.SwitchChatChannel, self, EDisplayInputActionPriority.UI_Pop)
  self:InitChatChannelStyle()
end

-- Original source @AssemblyChatHD.lua, lines 297-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:ExitActionBindState]
AssemblyChatHD.ExitActionBindState = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._tabClickHandler then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._tabClickHandler)
  end
end

-- Original source @AssemblyChatHD.lua, lines 304-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:SwitchChatChannel]
AssemblyChatHD.SwitchChatChannel = function(self)
  if self._chatType == DSChatType.DSChatCamp then
    self._chatType = DSChatType.DSChatTeam
  else
    self._chatType = DSChatType.DSChatCamp
  end
  self:InitChatChannelStyle()
end

-- Original source @AssemblyChatHD.lua, lines 315-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:InitChatChannelStyle]
AssemblyChatHD.InitChatChannelStyle = function(self)
  local showTxt = ""
  if self._chatType == DSChatType.DSChatCamp then
    showTxt = Module.Chat.Config.Loc.CampNPC
  else
    showTxt = Module.Chat.Config.Loc.ChatTeamLoc
  end
  self._wtChatChannelNameText:SetText(showTxt)
end

-- Original source @AssemblyChatHD.lua, lines 339-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_OnSwitchChatWindow]
AssemblyChatHD.OnSwitchChatWindow = function(self)
  if self._wtMsgOperationPanel:IsVisible() then
    self:HideMsgOperationPanel()
  else
    if Server.SDKInfoServer:GetShouldBlockGAMinorChat() then
      logwarning("AssemblyChatHD:_OnSwitchChatWindow should block minor chat")
      return
    end
    self:ShowMsgOperationPanel()
  end
end

-- Original source @AssemblyChatHD.lua, lines 354-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_OnChatDSUpdated]
AssemblyChatHD.OnChatDSUpdated = function(self, bRefreshMsgHistorySGB)
  loginfo("AssemblyChatHD:_OnChatDSUpdated")
  self.localSendFakeChatList = {}
  if bRefreshMsgHistorySGB then
    Timer.DelayCall(0.05, self.ShowMsgHistory, self)
  end
end

-- Original source @AssemblyChatHD.lua, lines 363-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_OnGetItemCount]
AssemblyChatHD.OnGetItemCount = function(self)
  return #self.chatList
end

-- Original source @AssemblyChatHD.lua, lines 369-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_OnProcessItemWidget]
AssemblyChatHD.OnProcessItemWidget = function(self, position, widget)
  local txtInfo = self.chatList[position + #self.chatList - self:_OnGetItemCount()]
  widget:SetInfo(txtInfo, self)
end

-- Original source @AssemblyChatHD.lua, lines 376-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:SendMsgInBox]
AssemblyChatHD.SendMsgInBox = function(self)
  loginfo("AssemblyChatHD:SendMsgInBox")
  if not self.bTest then
    local dsRoomId = Server.MatchServer:GetDsRoomId()
    self._chatType = self._chatType or DSChatType.DSChatTeam
    self._msgType = ChatMsgType.Str
    local txt = self._wtMsgInputTB:GetText()
    
    local function fCleanTxt()
    end
    
    Server.ChatServer:SendChat(dsRoomId, self._chatType, self._msgType, txt, fCleanTxt, nil, 1)
    self._wtMsgInputTB:SetText("")
    local fakeMsg = {
      dsRoomId = Server.MatchServer.DSRoomIDForSync,
      timeStamp = 1234567,
      chatType = DSChatType.DSChatTeam,
      msgType = ChatMsgType.Str,
      senderId = Server.AccountServer:GetPlayerId(),
      senderName = "虚假的我",
      content = txt,
      bHandle = false
    }
    table.insert(self.localSendFakeChatList, fakeMsg)
    self:ShowMsgHistory()
  else
    local fakeMsg = {
      dsRoomId = 123,
      timeStamp = 1234567,
      chatType = DSChatType.DSChatTeam,
      msgType = ChatMsgType.Str,
      senderId = Server.AccountServer:GetPlayerId(),
      senderName = "虚假的我",
      content = self._wtMsgInputTB:GetText(),
      bHandle = false
    }
    self.testChatHistory[#self.testChatHistory + 1] = fakeMsg
    self:_OnChatDSUpdated(true)
    self._wtMsgInputTB:SetText("")
  end
end

-- Original source @AssemblyChatHD.lua, lines 421-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:ShowMsgHistory]
AssemblyChatHD.ShowMsgHistory = function(self)
  loginfo("AssemblyChatHD:ShowMsgHistory")
  local chatListSrc = {}
  if self.bTest then
    deepcopy(chatListSrc, self.testChatHistory)
    chatListSrc = setdefault(chatListSrc, {})
    self.preServerChatHistoryNum = math.min(#chatListSrc, #self.chatList)
  else
    deepcopy(chatListSrc, Server.ChatServer.chatHistory)
    chatListSrc = setdefault(chatListSrc, {})
    self.preServerChatHistoryNum = math.min(#chatListSrc, #self.chatList)
  end
  for index, value in ipairs(chatListSrc) do
    if index > self.preServerChatHistoryNum then
      local chat = chatListSrc[index]
      self.chatList[index] = {}
      deepcopy(self.chatList[index], chat)
      self.chatList[index].recvTime = os.time()
    end
  end
  self:ScrollHistoryToEnd()
  self._wtWaterFallList:ForceSetScrollBarVisible(self.bInOperation)
  self:_TempFixedScrollBar()
end

-- Original source @AssemblyChatHD.lua, lines 458-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_TempFixedScrollBar]
AssemblyChatHD.TempFixedScrollBar = function(self)
  local function _delay()
    self._wtWaterFallList:SetAlwaysShowScrollbar(false)
  end

  Timer.DelayCall(0, _delay)
end

-- Original source @AssemblyChatHD.lua, lines 465-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_OnTextCommitted]
AssemblyChatHD.OnTextCommitted = function(self, inText, commitMethod)
  if commitMethod == ETextCommitType.OnEnter then
    loginfo("AssemblyChatHD:_OnTextCommitted, Commit on Enter")
    if inText ~= "" then
      loginfo("AssemblyChatHD:_OnTextCommitted, Send Something")
      self:SendMsgInBox()
    end
    self:HideMsgOperationPanel()
  end
end

-- Original source @AssemblyChatHD.lua, lines 477-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_OnTextChanged]
AssemblyChatHD.OnTextChanged = function(self, inText)
  inText = tostring(inText)
  local _, fixText = StringUtil.GetRealWidth(inText, self._maxChatLen)
  if fixText ~= inText then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ExceedChatMaxLen)
    self._wtMsgInputTB:SetText(fixText)
  end
  self.oldText = fixText
end

-- Original source @AssemblyChatHD.lua, lines 488-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:ScrollHistoryToEnd]
AssemblyChatHD.ScrollHistoryToEnd = function(self)
  local index = self:_OnGetItemCount()
  if index == 0 then
    return
  end
  self._wtWaterFallList:ScrollToEndByIndex(index)
end

-- Original source @AssemblyChatHD.lua, lines 496-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_OnMouseButtonUp]
AssemblyChatHD.OnMouseButtonUp = function(self, mouseEvent)
end

-- Original source @AssemblyChatHD.lua, lines 500-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:_OnMouseButtonDown]
AssemblyChatHD.OnMouseButtonDown = function(self, mouseEvent)
  if self.bInOperation then
    local sceenPos = mouseEvent:GetScreenSpacePosition()
    local geometry = self._wtMsgOperationPanel:GetCachedGeometry()
    local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
    if not isUnder then
      loginfo("AssemblyChatHD:_OnMouseButtonDown, Close input panel")
      self:HideMsgOperationPanel()
    end
  end
end

-- Original source @AssemblyChatHD.lua, lines 513-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyChatHD][string:TestRecieveChat]
AssemblyChatHD.TestRecieveChat = function(self, loopTime)
  loopTime = setdefault(loopTime, 2)
  if self.testSN then
    self.testSN = self.testSN + 1
  else
    self.testSN = 0
  end
  local index = self.testSN % #testChatListSample + 1
  self.testChatHistory[#self.testChatHistory + 1] = testChatListSample[index]
  self:_OnChatDSUpdated(true)
  if self.testSN < #testChatListSample then
    Timer.DelayCall(loopTime - 0.5 + math.random(0, 1), self.TestRecieveChat, self, loopTime)
  end
end

return AssemblyChatHD
