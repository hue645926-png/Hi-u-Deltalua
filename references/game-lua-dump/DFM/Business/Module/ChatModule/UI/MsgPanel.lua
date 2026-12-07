-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.MsgPanel
-- Debug sources: @MsgPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MsgPanel = {}

-- Original source @MsgPanel.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnMouseButtonDown].<upvalue:log>
MsgPanel.OnMouseButtonDown = function(...)
  logerror("[MsgPanel]", ...)
end

-- Original source @MsgPanel.lua, lines 23-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:Ctor]
MsgPanel.Ctor = function(self)
  log("MsgPanel:Ctor")
  self._wtCanvasPanel_0 = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._wtMsgOperationPanel = self:Wnd("MsgOperationPanel", UIWidgetBase)
  self._wtTempMsgSB = self:Wnd("TempMsgSB", UIScrollBox)
  self._wtMsgSendBtn = self:Wnd("MsgSendBtn", UIButton)
  self._wtMsgSendBtn:Event("OnClicked", self._OnMsgSendBtnClick, self)
  self._wtTxtInputPanel = self:Wnd("TxtInputPanel", UIWidgetBase)
  self._wtMsgInputTB = self:Wnd("MsgInputTB", UITextBlock)
  self._wtSelectedChannelNameText = self:Wnd("SelectedChannelNameText", UIWidgetBase)
  self._wtSpeakChannelCheck = self:Wnd("DFCheckBox_54", UICheckBox)
  self._wtArrowImage = self:Wnd("DFImage_66", UIImage)
  self._wtOpenSpeakChannelBack = self:Wnd("DFImage_76", UIImage)
  self._wtSpeakChannelMainPanel = self:Wnd("SpeakChannelMainPanel", UIWidgetBase)
  self._wtSpeakChannelMainTabs = UIGroupBox:NewOn(self:Wnd("SpeakChannelMainTabs"))
  self._wtVoiceTransRecordCB = self:Wnd("VoiceTransRecordBtn", UICheckBox)
  self._wtVoiceTransRecordCB:SetCallback(self._OnVoiceTransRecordCBStateChanged, self)
  self._wtVoicePanel = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._chatType = DSChatType.DSChatTeam
  self._msgType = ChatMsgType.Str
  self._msgInputType = EMsgInputType.kTxt
  self:FetchPresetChat()
  self._wtMainTabs = UIGroupBox:NewOn(self:Wnd("MainTabs"))
  if Server.ChatServer:HasNewAppoint() then
    self._wtMainTabs:InitGroup(self._OnMsgPanelOptCheckedChanged, self, 2, true)
  else
    self._wtMainTabs:InitGroup(self._OnMsgPanelOptCheckedChanged, self, 1, true)
  end
  self:InitSpeakChannelContent()
  self._wtSlotForContent = self:Wnd("DFNamedSlot_MakeAppointment", UIWidgetBase)
  self._wtSlotForInGameVoice = self:Wnd("DFNamedSlot_86", UIWidgetBase)
  if self._wtSlotForInGameVoice then
    self._wtSlotForInGameVoice:Collapsed()
  end
  self._inGameVoiceUI = nil
  self._isInGameVoiceOwner = false
end

-- Original source @MsgPanel.lua, lines 107-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:OnInitExtraData]
MsgPanel.OnInitExtraData = function(self, parentWidget, anchor, center, offset)
  log("MsgPanel:OnInitExtraData")
  self._parentWidget = parentWidget
  self.anchor, self.center, self.offset = anchor, center, offset
end

-- Original source @MsgPanel.lua, lines 113-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:OnOpen]
MsgPanel.OnOpen = function(self)
  log("MsgPanel:OnOpen")
  self.mHasCallCloseUI = false
  self:_ResetInGameVoiceStateOnOpen()
end

-- Original source @MsgPanel.lua, lines 122-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:OnClose]
MsgPanel.OnClose = function(self)
  log("MsgPanel:OnClose")
  UIManager:ClearSubUIByParent(self, self._wtTempMsgSB)
  self:_ClearChatMakeAppointContent()
  self:_ClearInGameVoiceContent()
end

-- Original source @MsgPanel.lua, lines 131-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:OnShowBegin]
MsgPanel.OnShowBegin = function(self)
  if Module.Chat:GetPresetChatIschanged() then
    self:FetchPresetChat()
  end
  self._wtMsgOperationPanel:SetRenderOpacity(0)
end

-- Original source @MsgPanel.lua, lines 138-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:OnShow]
MsgPanel.OnShow = function(self)
  self:TestOn()
  if Server.ChatServer:HasNewAppoint() then
    self._wtMainTabs:Check(2, true)
    Server.ChatServer:UpdateAppointNum(false)
  else
    self._wtMainTabs:Check(1, true)
  end
  self:InitSpeakChannelContent(false)
  self:UpdateChatMakeAppointState()
end

-- Original source @MsgPanel.lua, lines 155-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:OnHide]
MsgPanel.OnHide = function(self)
  self:TestOff()
  self:_RemoveChatMakeAppointContent()
  self:_RemoveInGameVoiceContent()
end

-- Original source @MsgPanel.lua, lines 163-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:TestOn]
MsgPanel.TestOn = function(self)
  self:AddListenersMsgPanel()
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnMouseButtonUp, self)
  self._buttonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
  self:SetVoiceTransRecordCB()
  Server.ChatServer:UpdateAppointEnable(false)
  self:_UpdatePanelPosition()
  self.mHasCallCloseUI = false
end

-- Original source @MsgPanel.lua, lines 179-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:TestOff]
MsgPanel.TestOff = function(self)
  local gameInst = GetGameInstance()
  if self._buttonUpHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
    self._buttonDownHandle = nil
  end
  Module.Chat.Config.evtSelectMsgStateUI:Invoke()
  self:RemoveAllLuaEvent()
  Server.ChatServer:UpdateAppointEnable(true)
  UIManager:RemoveSubUIByParent(self, self._wtTempMsgSB)
end

-- Original source @MsgPanel.lua, lines 197-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:InitSpeakChannelContent]
MsgPanel.InitSpeakChannelContent = function(self, callFromCtor)
  callFromCtor = setdefault(callFromCtor, true)
  self._wtOpenSpeakChannelBack:Collapsed()
  self._wtSpeakChannelMainPanel:Collapsed()
  if not self:IsMpGameMode() then
    self._wtSpeakChannelCheck:SetVisibility(ESlateVisibility.HitTestInvisible)
    self:SetType(true)
    return
  end
  local defaultChannel = 2
  local cacheChannel = Server.ChatServer:GetCacheTempState()
  if cacheChannel and cacheChannel == DSChatType.DSChatCamp then
    defaultChannel = 1
  end
  if callFromCtor then
    self._wtSpeakChannelCheck:SetCallback(self.OnSpeakChannelCheckClick, self)
    self._wtSpeakChannelMainTabs:InitGroup(self._OnSpeakOptionChanged, self, defaultChannel, true)
  else
    self._wtSpeakChannelCheck:SetIsChecked(false)
    self._wtSpeakChannelMainTabs:Check(defaultChannel, true)
  end
end

-- Original source @MsgPanel.lua, lines 223-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:IsMpGameMode]
MsgPanel.IsMpGameMode = function(self)
  if not InGameController then
    return false
  end
  if InGameController:Get():GetGamePlayerMode() == EDFMGamePlayMode.GamePlayMode_Conquest then
    return true
  end
  local isMpMode = InGameController:Get():IsMPMode()
  if not isMpMode then
    return false
  end
  return true
end

-- Original source @MsgPanel.lua, lines 240-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:OnSpeakChannelCheckClick]
MsgPanel.OnSpeakChannelCheckClick = function(self, bIsChecked)
  if not self:IsMpGameMode() then
    return
  end
  if bIsChecked then
    self._wtOpenSpeakChannelBack:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtSpeakChannelMainPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtOpenSpeakChannelBack:Collapsed()
    self._wtSpeakChannelMainPanel:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @MsgPanel.lua, lines 254-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnSpeakOptionChanged]
MsgPanel.OnSpeakOptionChanged = function(self, curActiveIndex, lastActiveIndex)
  if not self:IsMpGameMode() then
    return
  end
  if curActiveIndex == 1 then
    self._chatType = DSChatType.DSChatCamp
    self._wtSelectedChannelNameText:SetText(Module.Chat.Config.Loc.CampNPCLocText)
  else
    self._chatType = DSChatType.DSChatTeam
    self._wtSelectedChannelNameText:SetText(Module.Chat.Config.Loc.ChatTeamLocText)
  end
  Server.ChatServer:CacheTempState(self._chatType)
end

-- Original source @MsgPanel.lua, lines 278-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:AddListenersMsgPanel]
MsgPanel.AddListenersMsgPanel = function(self)
  self:AddLuaEvent(Module.Chat.Config.evtHiddenMsgWidget, self._CloseMsgPanel, self)
  self:AddLuaEvent(Module.Chat.Config.evtOnChatMsgCellClicked, self._CloseMsgPanel, self)
  self:AddLuaEvent(Module.Chat.Config.evtInGameVoiceToTextPanelClosed, self._OnInGameVoiceToTextPanelClosed, self)
  self:AddLuaEvent(Server.ChatServer.evtChatDSUpdated, self._OnChatDSUpdated, self)
  self:AddLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.SomethingInviteStateChange, self)
  self:AddLuaEvent(Module.Chat.Config.evtInGameTryToReleaseChatMsgBtn, self.OnInGameTryToReleaseChatMsgBtn, self)
end

-- Original source @MsgPanel.lua, lines 287-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_CloseMsgPanel]
MsgPanel.CloseMsgPanel = function(self)
  log("MsgPanel:_CloseMsgPanel")
  UIManager:CloseUI(self)
  self.mHasCallCloseUI = true
end

-- Original source @MsgPanel.lua, lines 293-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnChatDSUpdated]
MsgPanel.OnChatDSUpdated = function(self, bRefreshMsgHistorySGB)
  if bRefreshMsgHistorySGB and self._msgPanelType == EMsgPanelType.kChat then
    UIManager:RemoveSubUIByParent(self, self._wtTempMsgSB)
    self._wtTempMsgSB:Visible()
    for _, txtInfo in ipairs(Server.ChatServer.chatHistory) do
      if txtInfo.msgType == ChatMsgType.Appointment then
        UIManager:AddSubUI(self, UIName2ID.MsgAppoint, self._wtTempMsgSB, nil, txtInfo)
      else
        UIManager:AddSubUI(self, UIName2ID.ChatMsgCell, self._wtTempMsgSB, nil, txtInfo, EMsgPanelType.kChat)
      end
      if self._msgPanelType == EMsgPanelType.kChat then
        self._wtTempMsgSB:ScrollToEnd()
      else
        self._wtTempMsgSB:ScrollToStart()
      end
    end
  end
end

-- Original source @MsgPanel.lua, lines 314-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:SomethingInviteStateChange]
MsgPanel.SomethingInviteStateChange = function(self, reason, startIndexVal)
  if Module.Team.Field.GameTeamInviteViewModel:GetNoReceiveSignal() then
    self._wtSlotForContent:Collapsed()
    return
  end
  Module.Chat.Config.evtInGamePreBookCardUpdate:Invoke(reason)
  if Module.Team.Field.GameTeamInviteViewModel:GetPendingSum() <= 0 then
    self._wtSlotForContent:Collapsed()
  else
    if not self.chatMakeAppoint then
      self:UpdateChatMakeAppointState()
    end
    self._wtSlotForContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @MsgPanel.lua, lines 331-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:OnInGameTryToReleaseChatMsgBtn]
MsgPanel.OnInGameTryToReleaseChatMsgBtn = function(self)
  if self:_IsInGameVoiceOverlayActive() then
    self:_OnInGameVoicePanelClosed()
    self:_CloseMsgPanel()
  end
end

-- Original source @MsgPanel.lua, lines 338-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnMsgSendBtnClick]
MsgPanel.OnMsgSendBtnClick = function(self)
  log("MsgPanel:_OnMsgSendBtnClick")

  local function fCleanTxt()
    log("fCleanTxt")
    if self.mHasCallCloseUI then
      return
    end
    if self._wtMsgInputTB then
      self._wtMsgInputTB:SetText("")
    end
    UIManager:CloseUI(self)
    self.mHasCallCloseUI = true
  end

  local dsRoomId = Server.MatchServer:GetDsRoomId()
  local txt = self._wtMsgInputTB:GetText()
  Server.ChatServer:SendChat(dsRoomId, self._chatType, self._msgType, txt, fCleanTxt, nil, 1)
  fCleanTxt()
end

-- Original source @MsgPanel.lua, lines 365-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:SetMsgInputOffsetLeft]
MsgPanel.SetMsgInputOffsetLeft = function(self, left)
  left = tonumber(left)
  if not left then
    return false
  end
  local widget = self._wtMsgInputTB
  if not widget then
    return false
  end
  if not UWidgetLayoutLibrary or not UWidgetLayoutLibrary.SlotAsCanvasSlot then
    return false
  end
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(widget)
  if not (canvasSlot and canvasSlot.GetOffsets) or not canvasSlot.SetOffsets then
    return false
  end
  local offsets = canvasSlot:GetOffsets()
  if not offsets then
    return false
  end
  canvasSlot:SetOffsets(FMargin(left, offsets.Top, offsets.Right, offsets.Bottom))
  return true
end

-- Original source @MsgPanel.lua, lines 394-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnVoiceTransRecordCBStateChanged]
MsgPanel.OnVoiceTransRecordCBStateChanged = function(self, bIsChecked)
  log("MsgPanel:_OnVoiceTransRecordCBStateChanged", bIsChecked)
  self._wtVoiceTransRecordCB:SetIsChecked(false, false)
  self:OpenInGameVoiceToTextPanel(true)
end

-- Original source @MsgPanel.lua, lines 402-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnMsgPanelOptCheckedChanged]
MsgPanel.OnMsgPanelOptCheckedChanged = function(self, curActiveIndex, lastActiveIndex)
  log("MsgPanel:_OnMsgPanelOptCheckedChanged", curActiveIndex, lastActiveIndex)
  self._msgPanelType = curActiveIndex
  UIManager:RemoveSubUIByParent(self, self._wtTempMsgSB)
  self._wtTempMsgSB:Visible()
  if self._msgPanelType == EMsgPanelType.kChat then
    for _, txtInfo in ipairs(Server.ChatServer.chatHistory) do
      if txtInfo.msgType == ChatMsgType.Appointment then
        UIManager:AddSubUI(self, UIName2ID.MsgAppoint, self._wtTempMsgSB, nil, txtInfo)
      else
        UIManager:AddSubUI(self, UIName2ID.ChatMsgCell, self._wtTempMsgSB, nil, txtInfo, EMsgPanelType.kChat)
      end
      if self._msgPanelType == EMsgPanelType.kChat then
        self._wtTempMsgSB:ScrollToEnd()
      else
        self._wtTempMsgSB:ScrollToStart()
      end
    end
  elseif self._msgPanelType == EMsgPanelType.kConvenientChat then
    local keys = {}
    keys = table.keys(self.presetChatConfig)
    table.sort(keys)
    for index, key in pairs(keys) do
      local txtInfo = self.presetChatConfig[key]
      UIManager:AddSubUI(self, UIName2ID.ChatMsgCell, self._wtTempMsgSB, nil, txtInfo, EMsgPanelType.kConvenientChat)
    end
  elseif self._msgPanelType == EMsgPanelType.kTeamInvite then
    for i, txtInfo in pairs(Server.ChatServer.teamInviteHistory) do
      UIManager:AddSubUI(self, UIName2ID.InviteMsgCell, self._wtTempMsgSB, nil, txtInfo, i)
    end
  end
end

-- Original source @MsgPanel.lua, lines 445-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_IsInGameVoiceOverlayActive]
MsgPanel.IsInGameVoiceOverlayActive = function(self)
  return self._inGameVoiceUI ~= nil or self._isInGameVoiceOwner
end

-- Original source @MsgPanel.lua, lines 449-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnMouseButtonUp]
MsgPanel.OnMouseButtonUp = function(self, mouseEvent)
  log("MsgPanel:_OnMouseButtonUp")
  if self:_IsInGameVoiceOverlayActive() then
    self._bPressNotIsUnder = false
    return
  end
  local sceenPos = mouseEvent:GetScreenSpacePosition()
  local geometry = self._wtMsgOperationPanel:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  if not isUnder and self._bPressNotIsUnder then
    UIManager:CloseUI(self)
    self.mHasCallCloseUI = true
    Module.Chat.Config.evtSelectMsgStateUI:Invoke()
  end
  self._bPressNotIsUnder = true
end

-- Original source @MsgPanel.lua, lines 468-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnMouseButtonDown]
MsgPanel.OnMouseButtonDown__L468_484 = function(self, mouseEvent)
  log("MsgPanel:_OnMouseButtonDown")
  if self:_IsInGameVoiceOverlayActive() then
    self._bPressNotIsUnder = false
    return
  end
  local sceenPos = mouseEvent:GetScreenSpacePosition()
  local geometry = self._wtMsgOperationPanel:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  local geometry2 = self._wtSlotForContent:GetCachedGeometry()
  local isUnder2 = USlateBlueprintLibrary.IsUnderLocation(geometry2, sceenPos)
  self._bPressNotIsUnder = not isUnder and not isUnder2
end

-- Original source @MsgPanel.lua, lines 490-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:FetchPresetChat]
MsgPanel.FetchPresetChat = function(self)
  self.presetChatFunctionConfig = {}
  for _, v in pairs(Module.Chat.Config.presetChatFunctionTable) do
    self.presetChatFunctionConfig[v.FunctionID] = v.FunctionName
  end

  local function Contains(FiltedId, ID)
    for _, v in pairs(FiltedId) do
      if tostring(v) == tostring(ID) then
        return true
      end
    end
    return false
  end

  self.presetChatConfig = {}
  local gameMode = not self:IsMpGameMode() and 1 or 4
  logwarning("gameMode", gameMode)
  self._comminicateSetting = UClientComminicateSetting.Get(GetWorld())
  self._presetChatFiltedIdList = self._comminicateSetting.SolChatArray
  if self:IsMpGameMode() then
    self._presetChatFiltedIdList = self._comminicateSetting.BattleChatArray
  end
  local presetChatTableData = ChatLogic.LazyGetPresetChatDatatable()
  local presetChatTable = presetChatTableData[gameMode] or presetChatTableData[0]
  logtable(presetChatTable, true)
  logtable(presetChatTableData[3] or {}, true)
  local keys = table.keys(presetChatTable)
  local indexCount = 1
  for _, v in pairs(self._presetChatFiltedIdList) do
    local index = tostring(v)
    if Contains(keys, v) then
      local info = presetChatTable[index]
      local functionId = tostring(info.FunctionID)
      self.presetChatConfig[indexCount] = {
        tableid = gameMode,
        presetid = info.PresetChatID,
        content = info.PresetChat,
        fCallbackName = self.presetChatFunctionConfig[functionId]
      }
      indexCount = indexCount + 1
    end
  end
end

-- Original source @MsgPanel.lua, lines 554-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:SetVoiceTransRecordCB]
MsgPanel.SetVoiceTransRecordCB = function(self)
  local isCN = IsBuildRegionCN()
  if isCN and Module.GVoice:IsEnable() then
    self._wtVoiceTransRecordCB:Visible()
    self._wtVoicePanel:Visible()
    self:SetMsgInputOffsetLeft(self:_GetVoiceTransRecordBtnWidthOrDefault())
  else
    self._wtVoiceTransRecordCB:Collapsed()
    self._wtVoicePanel:Collapsed()
    self:SetMsgInputOffsetLeft(0)
  end
end

-- Original source @MsgPanel.lua, lines 567-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_GetVoiceTransRecordBtnWidthOrDefault]
MsgPanel.GetVoiceTransRecordBtnWidthOrDefault = function(self, defaultWidth)
  defaultWidth = tonumber(defaultWidth) or 88
  local widget = self._wtVoiceTransRecordCB
  if not widget then
    return defaultWidth
  end
  if widget.GetCachedGeometry then
    local geo = widget:GetCachedGeometry()
    if geo and geo.GetLocalSize then
      local size = geo:GetLocalSize()
      local w = size and tonumber(size.X)
      if w and 0 < w then
        return w
      end
    end
  end
  if widget.GetDesiredSize then
    local size = widget:GetDesiredSize()
    local w = size and tonumber(size.X)
    if w and 0 < w then
      return w
    end
  end
  return defaultWidth
end

-- Original source @MsgPanel.lua, lines 599-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_UpdatePanelPosition]
MsgPanel.UpdatePanelPosition = function(self)
  log("MsgPanel:_UpdatePanelPosition")
  local parentWidget = self._parentWidget
  local panelWigdget = self._wtMsgOperationPanel
  local anchor, center, offset = self.anchor, self.center, self.offset
  local anchor = self.anchor or LuaGlobalConst.CENTER_CENTER_VECTOR
  local center = self.center or LuaGlobalConst.CENTER_CENTER_VECTOR
  local offset = self.offset or 5
  self:ExecutePositionUpdate(self._parentWidget, self._wtMsgOperationPanel, anchor, center, offset)
  self:ExecutePositionUpdate(self._parentWidget, self._wtSlotForInGameVoice, anchor, center, offset)
  self._wtMsgOperationPanel:SetRenderOpacity(1)
end

-- Original source @MsgPanel.lua, lines 615-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:ExecutePositionUpdate]
MsgPanel.ExecutePositionUpdate = function(self, parentWidgetValue, panelWigdgetValue, anchorValue, centerValue, offsetValue)
  if ChatLogic.IsInGameStage() or type(self.DefaultOffset) == "userdata" then
    anchorValue, centerValue = ChatLogic.CalTheLegalAttachConfig(parentWidgetValue, panelWigdgetValue, self._wtCanvasPanel_0, self.DefaultOffset)
    ChatLogic.AttachWidgetTo(self, panelWigdgetValue, parentWidgetValue, self.DefaultOffset, anchorValue, centerValue)
  else
    UIUtil.AttachWidgetTo(self, panelWigdgetValue, parentWidgetValue, offsetValue, anchorValue, centerValue)
  end
end

-- Original source @MsgPanel.lua, lines 626-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:UpdateChatMakeAppointState]
MsgPanel.UpdateChatMakeAppointState = function(self)
  self:_RemoveChatMakeAppointContent()
  if Module.Team.Field.GameTeamInviteViewModel:GetPendingSum() > 0 then
    local dataValue, index = Module.Team.Field.GameTeamInviteViewModel:GetTheOldestPendingReq()
    if dataValue then
      self.chatMakeAppoint = Facade.UIManager:AddSubUI(self, UIName2ID.ChatMakeAppoint, self._wtSlotForContent)
      self._wtSlotForContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @MsgPanel.lua, lines 637-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_RemoveChatMakeAppointContent]
MsgPanel.RemoveChatMakeAppointContent = function(self)
  self.chatMakeAppoint = nil
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForContent)
end

-- Original source @MsgPanel.lua, lines 642-644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_ClearChatMakeAppointContent]
MsgPanel.ClearChatMakeAppointContent = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtSlotForContent)
end

-- Original source @MsgPanel.lua, lines 650-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_ResetInGameVoiceStateOnOpen]
MsgPanel.ResetInGameVoiceStateOnOpen = function(self)
  self:_ShowMsgOperationAfterInGameVoice()
  self:_RemoveInGameVoiceContent()
end

-- Original source @MsgPanel.lua, lines 657-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_HideMsgOperationForInGameVoice]
MsgPanel.HideMsgOperationForInGameVoice = function(self)
  if self._wtMsgOperationPanel then
    self._wtMsgOperationPanel:Collapsed()
  end
  if self._wtSlotForInGameVoice then
    self._wtSlotForInGameVoice:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @MsgPanel.lua, lines 666-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_ShowMsgOperationAfterInGameVoice]
MsgPanel.ShowMsgOperationAfterInGameVoice = function(self)
  if self._wtSlotForInGameVoice then
    self._wtSlotForInGameVoice:Collapsed()
  end
  if self._wtMsgOperationPanel then
    self._wtMsgOperationPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @MsgPanel.lua, lines 675-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:OpenInGameVoiceToTextPanel]
MsgPanel.OpenInGameVoiceToTextPanel = function(self, autoStartOnOpen)
  if not self._wtSlotForInGameVoice then
    return
  end
  if self._inGameVoiceUI then
    return
  end
  local autoStart = autoStartOnOpen ~= false
  if Module.GVoice and Module.GVoice.IsMicrophoneAvailable and not Module.GVoice:IsMicrophoneAvailable(true, true) then
    self:_ShowMsgOperationAfterInGameVoice()
    self:_RemoveInGameVoiceContent()
    return
  end
  self:_HideMsgOperationForInGameVoice()
  self._isInGameVoiceOwner = true
  self._inGameVoiceUI = Facade.UIManager:AddSubUI(self, UIName2ID.InGameVoiceToText, self._wtSlotForInGameVoice, nil, self._chatType, autoStart)
  if not self._inGameVoiceUI then
    self._isInGameVoiceOwner = false
    self:_ShowMsgOperationAfterInGameVoice()
    return
  end
end

-- Original source @MsgPanel.lua, lines 709-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnInGameVoiceToTextPanelClosed]
MsgPanel.OnInGameVoiceToTextPanelClosed = function(self, panelIns)
  local uiIns = getfromweak(self._inGameVoiceUI)
  if uiIns and panelIns and uiIns ~= panelIns then
    return
  end
  if self._inGameVoiceUI or self._isInGameVoiceOwner then
    self:_OnInGameVoicePanelClosed()
    self:_CloseMsgPanel()
  end
end

-- Original source @MsgPanel.lua, lines 722-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_OnInGameVoicePanelClosed]
MsgPanel.OnInGameVoicePanelClosed = function(self)
  self:_RemoveInGameVoiceContent(false)
end

-- Original source @MsgPanel.lua, lines 727-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_RemoveInGameVoiceContent]
MsgPanel.RemoveInGameVoiceContent = function(self, ModifyVisible)
  ModifyVisible = setdefault(ModifyVisible, true)
  self._inGameVoiceUI = nil
  if self._isInGameVoiceOwner and self._wtSlotForInGameVoice then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForInGameVoice)
  end
  self._isInGameVoiceOwner = false
  if ModifyVisible then
    self:_ShowMsgOperationAfterInGameVoice()
  end
end

-- Original source @MsgPanel.lua, lines 739-746.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.MsgPanel][string:_ClearInGameVoiceContent]
MsgPanel.ClearInGameVoiceContent = function(self)
  self._inGameVoiceUI = nil
  if self._isInGameVoiceOwner and self._wtSlotForInGameVoice then
    Facade.UIManager:ClearSubUIByParent(self, self._wtSlotForInGameVoice)
  end
  self._isInGameVoiceOwner = false
  self:_ShowMsgOperationAfterInGameVoice()
end

return MsgPanel
