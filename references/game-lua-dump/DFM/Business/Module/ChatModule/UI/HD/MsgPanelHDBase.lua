-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase
-- Debug sources: @MsgPanelHDBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MsgPanelHDBase = {}

-- Original source @MsgPanelHDBase.lua, lines 120-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:Ctor]
MsgPanelHDBase.Ctor = function(self)
  loginfo("MsgPanelHDBase:Ctor")
  self._wtMsgOperationPanel = self:Wnd("MsgOperationPanel", UIWidgetBase)
  self._wtTxtInputPanel = self:Wnd("TxtInputPanel", UIWidgetBase)
  self._wtMsgInputTB = self:Wnd("MsgInputTB", UITextBlock)
  self._wtMsgHistoryPanel = self:Wnd("MsgHistoryPanel", UIWidgetBase)
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "WaterfallScrollView", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtChatChannelNameText = self:Wnd("ChatChannelName", UITextBlock)
  self._wtMsgInputTB.OnTextCommitted:Add(self._OnTextCommitted, self)
  self._wtMsgInputTB.OnTextChanged:Add(self._OnTextChanged, self)
  self.evtHideOperationPanel = LuaEvent:NewIns("MsgPanelHDBase.evtHideOperationPanel")
  self.chatList = {}
  self.localSendFakeChatList = {}
  self.oldText = ""
  self.newMsgShowTime = 10
  self.preServerChatHistoryNum = 0
  self.historyNumInShowTime = 0
  self.maxNewMsgShowNum = 4
  self._wtMsgOperationPanel:SetVisibility(ESlateVisibility.Collapsed)
  self.bTest = IsInEditor() and false
  self.testChatHistory = {}
  self.uiName = "MsgPanelHDBase"
end

-- Original source @MsgPanelHDBase.lua, lines 155-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:OnOpen]
MsgPanelHDBase.OnOpen = function(self)
  loginfo("MsgPanelHDBase:OnOpen")
  self:_BindEvent()
  self.bInOperation = false
  if self.bTest then
    loginfo("MsgPanelHDBase:OnOpen, TEST MODE ON!")
    Timer.DelayCall(6, self.TestRecieveChat, self, 3.5)
  end
  self._wtWaterFallList:SetVisibility(ESlateVisibility.HitTestInvisible)
end

-- Original source @MsgPanelHDBase.lua, lines 171-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_BindEvent]
MsgPanelHDBase.BindEvent = function(self)
  self:AddLuaEvent(Server.ChatServer.evtChatDSUpdated, self._OnChatDSUpdated, self)
  self._gameHudOnGameHudStateChangedHandle = UGPGameHudDelegates.Get(GetGameInstance()).PostOnGameHudStateChanged:Add(self.OnGameHUDStateChanged, self)
  self._buttonUpHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Add(self._OnMouseButtonUp, self)
  self._buttonDownHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
  self._openBigMapHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnAdminPanelOpened:Add(self._OnBigMapOpen, self)
end

-- Original source @MsgPanelHDBase.lua, lines 182-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_UnbindEvent]
MsgPanelHDBase.UnbindEvent = function(self)
  self:RemoveAllLuaEvent()
  UGPGameHudDelegates.Get(GetGameInstance()).PostOnGameHudStateChanged:Remove(self._gameHudOnGameHudStateChangedHandle)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
  UDFMGameHudDelegates.Get(GetGameInstance()).OnAdminPanelOpened:Remove(self._openBigMapHandle)
end

-- Original source @MsgPanelHDBase.lua, lines 195-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:OnHideBegin]
MsgPanelHDBase.OnHideBegin = function(self)
  if IsHD() and self._CloseChatWindowHandle then
    self:RemoveInputActionBinding(self._CloseChatWindowHandle)
    self._CloseChatWindowHandle = nil
  end
end

-- Original source @MsgPanelHDBase.lua, lines 206-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:OnClose]
MsgPanelHDBase.OnClose = function(self)
  loginfo("MsgPanelHDBase:OnClose")
  self:_UnbindEvent()
end

-- Original source @MsgPanelHDBase.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:OnGameHUDStateChanged]
MsgPanelHDBase.OnGameHUDStateChanged = function(self)
end

-- Original source @MsgPanelHDBase.lua, lines 216-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:ShowMsgOperationPanel]
MsgPanelHDBase.ShowMsgOperationPanel = function(self)
  loginfo("MsgPanelHDBase:ShowMsgOperationPanel")
  UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), self.uiName, true, false)
  self._wtMsgOperationPanel:SetVisibility(ESlateVisibility.Visible)
  self._wtWaterFallList:SetVisibility(ESlateVisibility.Visible)
  self._wtMsgInputTB:SetKeyboardFocus()
  self.bInOperation = true
  self:ShowMsgHistory()
  self:EnterActionBindState()
  if IsHD() and not self._CloseChatWindowHandle then
    self._CloseChatWindowHandle = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self.HideMsgOperationPanel, self, EDisplayInputActionPriority.UI_Chat)
  end
end

-- Original source @MsgPanelHDBase.lua, lines 239-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:HideMsgOperationPanel]
MsgPanelHDBase.HideMsgOperationPanel = function(self)
  loginfo("MsgPanelHDBase:HideMsgOperationPanel")
  UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), self.uiName, false, false)
  self._wtMsgOperationPanel:SetVisibility(ESlateVisibility.Collapsed)
  self._wtWaterFallList:SetVisibility(ESlateVisibility.HitTestInvisible)
  self.bInOperation = false
  self:ScrollHistoryToEnd()
  self._wtWaterFallList:ForceSetScrollBarVisible(false)
  self._wtWaterFallList:SetAlwaysShowScrollbar(false)
  self:_TempFixedScrollBar()
  self.evtHideOperationPanel:Invoke()
  self:ExitActionBindState()
  if IsHD() then
    if self._CloseChatWindowHandle then
      self:RemoveInputActionBinding(self._CloseChatWindowHandle)
      self._CloseChatWindowHandle = nil
    end
    WidgetUtil.SetUserFocusToGameViewport()
  end
end

-- Original source @MsgPanelHDBase.lua, lines 266-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:EnterActionBindState]
MsgPanelHDBase.EnterActionBindState = function(self)
  if IsHD() then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    if inputMonitor then
      self._closeGamepadHandle = inputMonitor:AddDisplayActionBinding("CloseChat", EInputEvent.IE_Pressed, self._OnCloseByGamepad, self, EDisplayInputActionPriority.UI_Pop)
    end
  end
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

-- Original source @MsgPanelHDBase.lua, lines 307-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:ExitActionBindState]
MsgPanelHDBase.ExitActionBindState = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._tabClickHandler then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._tabClickHandler)
  end
  if IsHD() and self._closeGamepadHandle then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._closeGamepadHandle)
  end
end

-- Original source @MsgPanelHDBase.lua, lines 322-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:SwitchChatChannel]
MsgPanelHDBase.SwitchChatChannel = function(self)
  if self._chatType == DSChatType.DSChatCamp then
    self._chatType = DSChatType.DSChatTeam
  else
    self._chatType = DSChatType.DSChatCamp
  end
  self:InitChatChannelStyle()
end

-- Original source @MsgPanelHDBase.lua, lines 333-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:InitChatChannelStyle]
MsgPanelHDBase.InitChatChannelStyle = function(self)
  local showTxt = ""
  if self._chatType == DSChatType.DSChatCamp then
    showTxt = Module.Chat.Config.Loc.CampNPC
  else
    showTxt = Module.Chat.Config.Loc.ChatTeamLoc
  end
  self._wtChatChannelNameText:SetText(showTxt)
end

-- Original source @MsgPanelHDBase.lua, lines 357-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnSwitchChatWindow]
MsgPanelHDBase.OnSwitchChatWindow = function(self)
  if self._wtMsgOperationPanel:IsVisible() then
    self:HideMsgOperationPanel()
  else
    if Server.SDKInfoServer:GetShouldBlockGAMinorChat() then
      logwarning("MsgPanelHDBase:_OnSwitchChatWindow should block minor chat")
      return
    end
    if not self:ShouldShowMsgOperate() then
      return
    end
    self:ShowMsgOperationPanel()
  end
end

-- Original source @MsgPanelHDBase.lua, lines 377-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:ShouldShowMsgOperate]
MsgPanelHDBase.ShouldShowMsgOperate = function(self)
  local hudLayerController = Facade.UIManager:GetHUDLayerController()
  local hudState = hudLayerController and hudLayerController.state or nil
  if not hudState then
    return true
  end
  local noDisplayState = {
    EGameHUDState.GHS_RealOpenBag,
    EGameHUDState.GHS_RealOpenLoot
  }
  local isCommandMode = Module.GVoice:IsCommanderGameMode()
  if not isCommandMode then
    noDisplayState = {
      EGameHUDState.GHS_OpenMap,
      EGameHUDState.GHS_RealOpenBag,
      EGameHUDState.GHS_RealOpenLoot
    }
  end
  for _, noState in ipairs(noDisplayState) do
    if hudState:HasState(noState) then
      return false
    end
  end
  return true
end

-- Original source @MsgPanelHDBase.lua, lines 412-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnChatDSUpdated]
MsgPanelHDBase.OnChatDSUpdated = function(self, bRefreshMsgHistorySGB)
  loginfo("MsgPanelHDBase:_OnChatDSUpdated")
  self.localSendFakeChatList = {}
  if bRefreshMsgHistorySGB then
    Timer.DelayCall(0.05, self.ShowMsgHistory, self)
  end
end

-- Original source @MsgPanelHDBase.lua, lines 421-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnGetItemCount]
MsgPanelHDBase.OnGetItemCount = function(self)
  return #self.chatList
end

-- Original source @MsgPanelHDBase.lua, lines 427-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnProcessItemWidget]
MsgPanelHDBase.OnProcessItemWidget = function(self, position, widget)
  local txtInfo = self.chatList[position + #self.chatList - self:_OnGetItemCount()]
  widget:SetInfo(txtInfo, self)
end

-- Original source @MsgPanelHDBase.lua, lines 434-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:SendMsgInBox]
MsgPanelHDBase.SendMsgInBox = function(self)
  loginfo("MsgPanelHDBase:SendMsgInBox")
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

-- Original source @MsgPanelHDBase.lua, lines 479-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:ShowMsgHistory]
MsgPanelHDBase.ShowMsgHistory = function(self)
  loginfo("MsgPanelHDBase:ShowMsgHistory")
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

-- Original source @MsgPanelHDBase.lua, lines 532-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnTextCommitted]
MsgPanelHDBase.OnTextCommitted = function(self, inText, commitMethod)
  if commitMethod == ETextCommitType.OnEnter then
    loginfo("MsgPanelHDBase:_OnTextCommitted, Commit on Enter")
    if inText ~= "" then
      loginfo("MsgPanelHDBase:_OnTextCommitted, Send Something")
      self:SendMsgInBox()
    end
    self:HideMsgOperationPanel()
  end
end

-- Original source @MsgPanelHDBase.lua, lines 544-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnTextChanged]
MsgPanelHDBase.OnTextChanged = function(self, inText)
  inText = tostring(inText)
  local _, fixText = StringUtil.GetRealWidth(inText, self._maxChatLen)
  if fixText ~= inText then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ExceedChatMaxLen)
    self._wtMsgInputTB:SetText(fixText)
  end
  self.oldText = fixText
end

-- Original source @MsgPanelHDBase.lua, lines 555-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:ScrollHistoryToEnd]
MsgPanelHDBase.ScrollHistoryToEnd = function(self)
  local index = self:_OnGetItemCount()
  if index == 0 then
    return
  end
  self._wtWaterFallList:ScrollToEndByIndex(index)
end

-- Original source @MsgPanelHDBase.lua, lines 563-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnMouseButtonUp]
MsgPanelHDBase.OnMouseButtonUp = function(self, mouseEvent)
end

-- Original source @MsgPanelHDBase.lua, lines 567-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnMouseButtonDown]
MsgPanelHDBase.OnMouseButtonDown = function(self, mouseEvent)
  if self.bInOperation then
    local sceenPos = mouseEvent:GetScreenSpacePosition()
    local geometry = self._wtMsgOperationPanel:GetCachedGeometry()
    local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
    if not isUnder then
      loginfo("MsgPanelHDBase:_OnMouseButtonDown, Close input panel")
      self:HideMsgOperationPanel()
    end
  end
end

-- Original source @MsgPanelHDBase.lua, lines 580-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnBigMapOpen]
MsgPanelHDBase.OnBigMapOpen = function(self, bOpened)
  local isCommandMode = Module.GVoice:IsCommanderGameMode()
  if not isCommandMode then
    return
  end
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  local uiIns = hudLayerController:GetHudByName("MsgPanel_PC")
  if bOpened then
    if isvalid(uiIns) and isvalid(uiIns:GetCppInst()) then
      hudLayerController:OnMovePanelToLayer("MsgPanel_PC", EHUDBaseZorder.LargePopup)
    end
  elseif isvalid(uiIns) and isvalid(uiIns:GetCppInst()) then
    hudLayerController:OnMovePanelToLayer("MsgPanel_PC", EHUDBaseZorder.Popup)
  end
end

-- Original source @MsgPanelHDBase.lua, lines 603-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:_OnCloseByGamepad]
MsgPanelHDBase.OnCloseByGamepad = function(self)
  if not IsHD() then
    return
  end
  local bIsGamepad = UGPInputHelper.GetCurrentInputType(self) == EGPInputType.Gamepad
  if bIsGamepad then
    self:HideMsgOperationPanel()
  end
end

-- Original source @MsgPanelHDBase.lua, lines 614-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanelHDBase][string:TestRecieveChat]
MsgPanelHDBase.TestRecieveChat = function(self, loopTime)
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

return MsgPanelHDBase
