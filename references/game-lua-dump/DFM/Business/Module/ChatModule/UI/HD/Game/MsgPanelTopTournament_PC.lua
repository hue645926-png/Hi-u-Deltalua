-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC
-- Debug sources: @MsgPanelTopTournament_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MsgPanelTopTournament_PC = {}

-- Original source @MsgPanelTopTournament_PC.lua, lines 28-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:Ctor]
MsgPanelTopTournament_PC.Ctor = function(self)
  self.uiName = "MsgPanelTopTournament_PC"
  self._maxChatLen = 81
  self._bIsInGame = false
  self._switchChatWindowHandle = -1
  self._wtSlotForContent = self:Wnd("DFNamedSlot_MakeAppointment", UIWidgetBase)
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 46-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:OnOpen]
MsgPanelTopTournament_PC.OnOpen = function(self)
  AssemblyChatHD.OnOpen(self)
  local _curGameFlow = UGameFlowDelegates.GetGameFlowDelegates(GetGameInstance()):GetCurGameFlowStage()
  self:_GameFlowChangeEnter(_curGameFlow)
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 56-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:_BindEvent]
MsgPanelTopTournament_PC.BindEvent = function(self)
  AssemblyChatHD._BindEvent(self)
  if not self._bIsInGame then
    self:RemoveInputActionBinding(self._switchChatWindowHandle)
    self._switchChatWindowHandle = self:AddInputActionBinding("OpenChat", EInputEvent.IE_Pressed, self._OnSwitchChatWindow, self, EDisplayInputActionPriority.UI_Chat)
  end
  LuaGlobalEvents.evtGameFlowChangeEnter:AddListener(self._GameFlowChangeEnter, self)
  LuaGlobalEvents.evtGameFlowChangeLeave:AddListener(self._GameFlowChangeLeave, self)
  self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 76-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:_UnbindEvent]
MsgPanelTopTournament_PC.UnbindEvent = function(self)
  AssemblyChatHD._UnbindEvent(self)
  self:RemoveInputActionBinding(self._switchChatWindowHandle)
  LuaGlobalEvents.evtGameFlowChangeEnter:RemoveListener(self._GameFlowChangeEnter, self)
  LuaGlobalEvents.evtGameFlowChangeLeave:RemoveListener(self._GameFlowChangeLeave, self)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 94-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:_GameFlowChangeEnter]
MsgPanelTopTournament_PC.GameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game or gameFlowType == EGameFlowStageType.GameSettlement then
    self._bIsInGame = true
    local curInpurtType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    self:_OnInputTypeChanged(curInpurtType)
  end
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 104-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:_GameFlowChangeLeave]
MsgPanelTopTournament_PC.GameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game or gameFlowType == EGameFlowStageType.GameSettlement then
    self._bIsInGame = false
    self:RemoveInputActionBinding(self._switchChatWindowHandle)
    self._switchChatWindowHandle = self:AddInputActionBinding("OpenChat", EInputEvent.IE_Pressed, self._OnSwitchChatWindow, self, EDisplayInputActionPriority.UI_Chat)
  end
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 113-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:SetOffset]
MsgPanelTopTournament_PC.SetOffset = function(self, offset)
  self._wtMsgOperationPanel:SetRenderTranslation(offset)
  self._wtMsgHistoryPanel:SetRenderTranslation(offset)
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 118-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:_OnTextChanged]
MsgPanelTopTournament_PC.OnTextChanged = function(self, inText)
  inText = tostring(inText)
  local _, fixText = StringUtil.GetRealWidth(inText, self._maxChatLen)
  if fixText ~= inText then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ExceedChatMaxLen)
    self._wtMsgInputTB:SetText(fixText)
  end
  self.oldText = fixText
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 130-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:_OnInputTypeChanged]
MsgPanelTopTournament_PC.OnInputTypeChanged = function(self, InputType)
  if self._bIsInGame then
    if InputType == EGPInputType.Gamepad then
      self:RemoveInputActionBinding(self._switchChatWindowHandle)
    else
      self:RemoveInputActionBinding(self._switchChatWindowHandle)
      self._switchChatWindowHandle = self:AddInputActionBinding("OpenChat", EInputEvent.IE_Pressed, self._OnSwitchChatWindow, self, EDisplayInputActionPriority.UI_Chat)
    end
  end
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 143-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:OnShow]
MsgPanelTopTournament_PC.OnShow = function(self)
  AssemblyChatHD.OnShow(self)
  self:AddLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.SomethingInviteStateChange, self)
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 148-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:OnHide]
MsgPanelTopTournament_PC.OnHide = function(self)
  self:RemoveLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.SomethingInviteStateChange)
  self:_RemoveChatMakeAppointContent()
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:OnClose]
MsgPanelTopTournament_PC.OnClose = function(self)
  AssemblyChatHD.OnClose(self)
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 157-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:HideMsgOperationPanel]
MsgPanelTopTournament_PC.HideMsgOperationPanel = function(self)
  AssemblyChatHD.HideMsgOperationPanel(self)
  self:_RemoveChatMakeAppointContent()
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 162-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:ShowMsgOperationPanel]
MsgPanelTopTournament_PC.ShowMsgOperationPanel = function(self)
  AssemblyChatHD.ShowMsgOperationPanel(self)
  self:UpdateChatMakeAppointState()
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 167-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:SomethingInviteStateChange]
MsgPanelTopTournament_PC.SomethingInviteStateChange = function(self, reason, startIndexVal)
  if Module.Team.Field.GameTeamInviteViewModel:GetNoReceiveSignal() then
    self._wtSlotForContent:Collapsed()
    return
  end
  Module.Chat.Config.evtInGamePreBookCardUpdate:Invoke(reason)
  if Module.Team.Field.GameTeamInviteViewModel:GetPendingSum() <= 0 then
    self._wtSlotForContent:Collapsed()
  else
    if not self.chatMakeAppoint and self.bInOperation then
      self:UpdateChatMakeAppointState()
    end
    self._wtSlotForContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 184-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:UpdateChatMakeAppointState]
MsgPanelTopTournament_PC.UpdateChatMakeAppointState = function(self)
  self:_RemoveChatMakeAppointContent()
  if Module.Team.Field.GameTeamInviteViewModel:GetPendingSum() > 0 then
    local dataValue, index = Module.Team.Field.GameTeamInviteViewModel:GetTheOldestPendingReq()
    if dataValue then
      self.chatMakeAppoint = Facade.UIManager:AddSubUI(self, UIName2ID.ChatMakeAppoint, self._wtSlotForContent)
      self._wtSlotForContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 195-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:_RemoveChatMakeAppointContent]
MsgPanelTopTournament_PC.RemoveChatMakeAppointContent = function(self)
  self.chatMakeAppoint = nil
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForContent)
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:_ClearChatMakeAppointContent]
MsgPanelTopTournament_PC.ClearChatMakeAppointContent = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtSlotForContent)
end

-- Original source @MsgPanelTopTournament_PC.lua, lines 204-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.Game.MsgPanelTopTournament_PC][string:_OnMouseButtonDown]
MsgPanelTopTournament_PC.OnMouseButtonDown = function(self, mouseEvent)
  if self.bInOperation then
    local sceenPos = mouseEvent:GetScreenSpacePosition()
    local geometry = self._wtMsgOperationPanel:GetCachedGeometry()
    local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
    local geometry2 = self._wtSlotForContent:GetCachedGeometry()
    local isUnder2 = USlateBlueprintLibrary.IsUnderLocation(geometry2, sceenPos)
    if not isUnder and not isUnder2 then
      loginfo("MsgPanelHDBase:_OnMouseButtonDown, Close input panel")
      self:HideMsgOperationPanel()
    end
  end
end

return MsgPanelTopTournament_PC
