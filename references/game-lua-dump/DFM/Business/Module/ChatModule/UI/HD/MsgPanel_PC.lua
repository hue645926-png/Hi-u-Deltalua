-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC
-- Debug sources: @MsgPanel_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MsgPanel_PC = {}

-- Original source @MsgPanel_PC.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:UnRegisterCppActorDelegate].<upvalue:GetInGameController>
MsgPanel_PC.UnRegisterCppActorDelegate = function()
  return InGameController:Get()
end

-- Original source @MsgPanel_PC.lua, lines 29-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:Ctor]
MsgPanel_PC.Ctor = function(self)
  self.uiName = "MsgPanel_PC"
  self._maxChatLen = 81
  self._bIsInGame = false
  self._switchChatWindowHandle = -1
  self._wtSlotForContent = self:Wnd("DFNamedSlot_MakeAppointment", UIWidgetBase)
end

-- Original source @MsgPanel_PC.lua, lines 47-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:OnOpen]
MsgPanel_PC.OnOpen = function(self)
  MsgPanelHDBase.OnOpen(self)
  local _curGameFlow = UGameFlowDelegates.GetGameFlowDelegates(GetGameInstance()):GetCurGameFlowStage()
  self:_GameFlowChangeEnter(_curGameFlow)
  self:AddStateToInVisibleGameHudState(EGameHUDState.GHS_ObserverMode)
  self:AddStateToInVisibleGameHudState(EGameHUDState.GHS_CutScene)
  self:RegisterCppActorDelegate()
end

-- Original source @MsgPanel_PC.lua, lines 63-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_BindEvent]
MsgPanel_PC.BindEvent = function(self)
  MsgPanelHDBase._BindEvent(self)
  if not self._bIsInGame then
    self:RemoveInputActionBinding(self._switchChatWindowHandle)
    self._switchChatWindowHandle = self:AddInputActionBinding("OpenChat", EInputEvent.IE_Pressed, self._OnSwitchChatWindow, self, EDisplayInputActionPriority.UI_Chat)
  end
  LuaGlobalEvents.evtGameFlowChangeEnter:AddListener(self._GameFlowChangeEnter, self)
  LuaGlobalEvents.evtGameFlowChangeLeave:AddListener(self._GameFlowChangeLeave, self)
  self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
end

-- Original source @MsgPanel_PC.lua, lines 83-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_UnbindEvent]
MsgPanel_PC.UnbindEvent = function(self)
  MsgPanelHDBase._UnbindEvent(self)
  self:RemoveInputActionBinding(self._switchChatWindowHandle)
  LuaGlobalEvents.evtGameFlowChangeEnter:RemoveListener(self._GameFlowChangeEnter, self)
  LuaGlobalEvents.evtGameFlowChangeLeave:RemoveListener(self._GameFlowChangeLeave, self)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @MsgPanel_PC.lua, lines 100-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:OnGameHUDStateChanged]
MsgPanel_PC.OnGameHUDStateChanged = function(self)
  MsgPanelHDBase.OnGameHUDStateChanged(self)
end

-- Original source @MsgPanel_PC.lua, lines 119-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_GameFlowChangeEnter]
MsgPanel_PC.GameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game or gameFlowType == EGameFlowStageType.GameSettlement then
    self._bIsInGame = true
    local curInpurtType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    self:_OnInputTypeChanged(curInpurtType)
  end
end

-- Original source @MsgPanel_PC.lua, lines 129-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_GameFlowChangeLeave]
MsgPanel_PC.GameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game or gameFlowType == EGameFlowStageType.GameSettlement then
    self._bIsInGame = false
    self:RemoveInputActionBinding(self._switchChatWindowHandle)
    self._switchChatWindowHandle = self:AddInputActionBinding("OpenChat", EInputEvent.IE_Pressed, self._OnSwitchChatWindow, self, EDisplayInputActionPriority.UI_Chat)
  end
end

-- Original source @MsgPanel_PC.lua, lines 138-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:SetOffset]
MsgPanel_PC.SetOffset = function(self, offset)
  self._wtMsgOperationPanel:SetRenderTranslation(offset)
  self._wtMsgHistoryPanel:SetRenderTranslation(offset)
end

-- Original source @MsgPanel_PC.lua, lines 143-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_OnTextChanged]
MsgPanel_PC.OnTextChanged = function(self, inText)
  inText = tostring(inText)
  local _, fixText = StringUtil.GetRealWidth(inText, self._maxChatLen)
  if fixText ~= inText then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ExceedChatMaxLen)
    self._wtMsgInputTB:SetText(fixText)
  end
  self.oldText = fixText
end

-- Original source @MsgPanel_PC.lua, lines 155-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_OnInputTypeChanged]
MsgPanel_PC.OnInputTypeChanged = function(self, InputType)
  if self._bIsInGame then
    if InputType == EGPInputType.Gamepad then
      self:RemoveInputActionBinding(self._switchChatWindowHandle)
    else
      self:RemoveInputActionBinding(self._switchChatWindowHandle)
      self._switchChatWindowHandle = self:AddInputActionBinding("OpenChat", EInputEvent.IE_Pressed, self._OnSwitchChatWindow, self, EDisplayInputActionPriority.UI_Chat)
    end
  end
end

-- Original source @MsgPanel_PC.lua, lines 168-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:OnShow]
MsgPanel_PC.OnShow = function(self)
  MsgPanelHDBase.OnShow(self)
  self:AddLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.SomethingInviteStateChange, self)
  self:UpdateSpecialTypeIfNeedInBigMap()
end

-- Original source @MsgPanel_PC.lua, lines 174-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:OnHide]
MsgPanel_PC.OnHide = function(self)
  MsgPanelHDBase.OnHide(self)
  self:RemoveLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.SomethingInviteStateChange)
  self:_RemoveChatMakeAppointContent()
  self:UpdateSpecialTypeIfNeedInBigMap()
end

-- Original source @MsgPanel_PC.lua, lines 181-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:OnClose]
MsgPanel_PC.OnClose = function(self)
  MsgPanelHDBase.OnClose(self)
  self:UnRegisterCppActorDelegate()
end

-- Original source @MsgPanel_PC.lua, lines 187-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:RegisterCppActorDelegate]
MsgPanel_PC.RegisterCppActorDelegate = function(self)
  local gameState = GetInGameController():GetGameState()
  if gameState == nil then
    return
  end
  if GetInGameController():GetGamePlayerMode() ~= EDFMGamePlayMode.GamePlayMode_Breakthrough then
    return
  end
  gameState.onCurStage:Add(self.OnCurStageChanged, self)
end

-- Original source @MsgPanel_PC.lua, lines 201-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:UnRegisterCppActorDelegate]
MsgPanel_PC.UnRegisterCppActorDelegate__L201_213 = function(self)
  local gameState = GetInGameController():GetGameState()
  if gameState == nil then
    return
  end
  if GetInGameController():GetGamePlayerMode() ~= EDFMGamePlayMode.GamePlayMode_Breakthrough then
    return
  end
  gameState.onCurStage:Remove(self.OnCurStageChanged, self)
end

-- Original source @MsgPanel_PC.lua, lines 217-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:OnCurStageChanged]
MsgPanel_PC.OnCurStageChanged = function(self, stage)
  if stage == EBreakthroughStage.PreElection then
    self:SetType(3)
    self.mSpecialTypeValue = 3
  elseif stage == EBreakthroughStage.PreMatch then
    self:SetType(0)
    self.mSpecialTypeValue = 0
  end
end

-- Original source @MsgPanel_PC.lua, lines 227-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_OnBigMapOpen]
MsgPanel_PC.OnBigMapOpen = function(self, bOpened)
  MsgPanelHDBase._OnBigMapOpen(self, bOpened)
  self:UpdateSpecialTypeIfNeedInBigMap()
end

-- Original source @MsgPanel_PC.lua, lines 232-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:UpdateSpecialTypeIfNeedInBigMap]
MsgPanel_PC.UpdateSpecialTypeIfNeedInBigMap = function(self)
  local isCommandMode = Module.GVoice:IsCommanderGameMode()
  if not isCommandMode then
    return
  end
  local playerState = Facade.GameFlowManager:GetPlayerState()
  local mapInfoComp = UE.GameplayBlueprintHelper.FindComponentByClass(playerState, UE.MapInfoComponent)
  if mapInfoComp then
    local bIsAdminPanelOpened = mapInfoComp.bIsAdminPanelOpened
    if bIsAdminPanelOpened then
      self:SetType(4)
    elseif self.mSpecialTypeValue then
      self:SetType(self.mSpecialTypeValue)
    end
  end
end

-- Original source @MsgPanel_PC.lua, lines 253-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:HideMsgOperationPanel]
MsgPanel_PC.HideMsgOperationPanel = function(self)
  MsgPanelHDBase.HideMsgOperationPanel(self)
  self:_RemoveChatMakeAppointContent()
  self:UpdateSpecialTypeIfNeedInBigMap()
end

-- Original source @MsgPanel_PC.lua, lines 259-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:ShowMsgOperationPanel]
MsgPanel_PC.ShowMsgOperationPanel = function(self)
  MsgPanelHDBase.ShowMsgOperationPanel(self)
  self:UpdateChatMakeAppointState()
  self:UpdateSpecialTypeIfNeedInBigMap()
end

-- Original source @MsgPanel_PC.lua, lines 265-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:SomethingInviteStateChange]
MsgPanel_PC.SomethingInviteStateChange = function(self, reason, startIndexVal)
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
    if self.bInOperation then
      self._wtSlotForContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @MsgPanel_PC.lua, lines 285-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:UpdateChatMakeAppointState]
MsgPanel_PC.UpdateChatMakeAppointState = function(self)
  self:_RemoveChatMakeAppointContent()
  if Module.Team.Field.GameTeamInviteViewModel:GetPendingSum() > 0 then
    local dataValue, index = Module.Team.Field.GameTeamInviteViewModel:GetTheOldestPendingReq()
    if dataValue then
      self.chatMakeAppoint = Facade.UIManager:AddSubUI(self, UIName2ID.ChatMakeAppoint, self._wtSlotForContent)
      self._wtSlotForContent:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @MsgPanel_PC.lua, lines 296-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_RemoveChatMakeAppointContent]
MsgPanel_PC.RemoveChatMakeAppointContent = function(self)
  self.chatMakeAppoint = nil
  Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForContent)
end

-- Original source @MsgPanel_PC.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_ClearChatMakeAppointContent]
MsgPanel_PC.ClearChatMakeAppointContent = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtSlotForContent)
end

-- Original source @MsgPanel_PC.lua, lines 305-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.MsgPanel_PC][string:_OnMouseButtonDown]
MsgPanel_PC.OnMouseButtonDown = function(self, mouseEvent)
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

return MsgPanel_PC
