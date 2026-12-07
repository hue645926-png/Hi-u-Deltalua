-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance
-- Debug sources: @SystemSettingHDEntrance.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDEntrance = {}

-- Original source @SystemSettingHDEntrance.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:GetRedeployBtnCanClick].<upvalue:GetInGameController>
SystemSettingHDEntrance.GetRedeployBtnCanClick = function()
  return InGameController:Get()
end

-- Original source @SystemSettingHDEntrance.lua, lines 71-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:Ctor]
SystemSettingHDEntrance.Ctor = function(self)
  self:_BindWidget()
  self:_BindBtnEvent()
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  loginfo("SystemSettingHDEntrance currentGameFlow=" .. currentGameFlow)
  if currentGameFlow == EGameFlowStageType.Game then
    self._wtBtnQuitGame:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnBreakOut:SetVisibility(ESlateVisibility.Visible)
    if Module.Guide:IsInNewPlayerMatch() then
      self._wtBtnBackToModeHall:SetVisibility(ESlateVisibility.Visible)
      self._wtBtnLeaveBattle:SetVisibility(ESlateVisibility.Collapsed)
    else
      self._wtBtnBackToModeHall:SetVisibility(ESlateVisibility.Collapsed)
      self._wtBtnLeaveBattle:SetVisibility(ESlateVisibility.Visible)
    end
  else
    self._wtBtnBreakOut:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnLeaveBattle:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnTeamInfo:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnBackToModeHall:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnQuitGame:SetVisibility(ESlateVisibility.Visible)
  end
  if VersionUtil.IsShipping() then
    self._wtBtnOpenGMPanel:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnLogUpload:SetVisibility(ESlateVisibility.Collapsed)
    if self._wtBtnOpenImGuiPanel then
      self._wtBtnOpenImGuiPanel:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  if not IsInEditor() then
    self._wtBtnStopPIE:SetVisibility(ESlateVisibility.Collapsed)
  end
  if Server.IrisSafeHouseServer.bIsInRange then
    self._wtBtnLeaveRange:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtBtnLeaveRange:SetVisibility(ESlateVisibility.Collapsed)
  end
  if not Facade.GameFlowManager:CheckMainFlowSOL(currentGameFlow) or Server.IrisSafeHouseServer.bIsInRange or ItemOperaTool.bIsInCollectionRoom then
    self._wtSafeHouseBreakOut:SetVisibility(ESlateVisibility.Collapsed)
  end
  if currentGameFlow == EGameFlowStageType.ModeHall then
    self._wtBtnBackToModeHall:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnSettings:SetVisibility(ESlateVisibility.Collapsed)
  end
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if isvalid(gameState) then
    local GM = gameState.DFMGamePlayerMode
    if GM ~= EDFMGamePlayMode.GamePlayMode_Breakthrough and GM ~= EDFMGamePlayMode.GamePlayMode_Conquest then
      self._wtBtnRedeploy:SetVisibility(ESlateVisibility.Collapsed)
    elseif Server.IrisSafeHouseServer.bIsInRange then
      self._wtBtnRedeploy:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    self._wtBtnRedeploy:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:UpdateRedeployButtonVisible()
  local members = self:_GetTeamOtherMembers(currentGameFlow)
  loginfo("SystemSettingHDEntrance members number=" .. #members)
  if 0 < #members then
    Module.SystemSetting.Field:SetCachedTeamMembers(members)
  else
    self._wtBtnVoiceReport:SetVisibility(ESlateVisibility.Collapsed)
  end
  if Module.Guide:IsInNewPlayerMatch() then
    self._wtBtnRechallenge:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtBtnRechallenge:SetVisibility(ESlateVisibility.Collapsed)
  end
  local bInParkour = false
  local character = InGameController:Get():GetGPCharacter()
  if isvalid(character) then
    local interactComp = character.InteractorComponent
    if isvalid(interactComp) and isvalid(interactComp.Interactor_ParkourStart) then
      bInParkour = true
    end
  end
  if bInParkour then
    self._wtBtnCancelParkour:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtBtnCancelParkour:SetVisibility(ESlateVisibility.Collapsed)
  end
  local allButton = self:Wnd("BtnContianer", UIWidgetBase):GetAllChildren()
  local set = false
  for i, _ in ipairs(allButton) do
    local btn = allButton[#allButton - i + 1]
    local DFMButton_22_Visible = btn.DFMButton_22:GetVisibility() ~= ESlateVisibility.Collapsed and btn.DFMButton_22:GetVisibility() ~= ESlateVisibility.Hidden
    if not set and DFMButton_22_Visible then
      btn:BP_SetLine(true)
      set = true
    else
      btn:BP_SetLine(false)
    end
  end
  self:SetCPPValue("WantedInputMode", EGPInputModeType.UIOnly)
  self._wtBtnContianer = self:Wnd("BtnContianer", UIWidgetBase)
  if IsConsole() then
    self._wtBtnQuitGame:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SystemSettingHDEntrance.lua, lines 207-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:OnOpen]
SystemSettingHDEntrance.OnOpen = function(self)
  self._bOnceLeaveBattle = false
  UDFMGameplayDelegates.Get(GetWorld()).BreakthroughOnClientRedeployStateChanged:Add(self.OnClientRedeployStateChanged, self)
end

-- Original source @SystemSettingHDEntrance.lua, lines 213-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:_BindWidget]
SystemSettingHDEntrance.BindWidget = function(self)
  self._wtBtnReturn = self:Wnd("Btn_Return", UIWidgetBase):Wnd("Button_94", UIWidgetBase)
  self._wtBtnSettings = self:Wnd("Btn_Settings", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnLeaveBattle = self:Wnd("Btn_LeaveBattle", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnLeaveRange = self:Wnd("Btn_SafeHouseLeaveRange", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnBackToModeHall = self:Wnd("Btn_BackToModeHall", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnQuitGame = self:Wnd("Btn_QuitGame", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnOpenGMPanel = self:Wnd("Btn_OpenGMPanel", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnOpenImGuiPanel = self:Wnd("Btn_OpenImGuiPanel", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnStopPIE = self:Wnd("Btn_StopPIE", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtSafeHouseBreakOut = self:Wnd("Btn_SafeHouseBreakOut", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnRedeploy = self:Wnd("Btn_Redeploy", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnVoiceReport = self:Wnd("Btn_VoiceReporting", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnLogUpload = self:Wnd("Btn_LogUpload", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnBreakOut = self:Wnd("Btn_BreakOut", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnVehicleBreakOut = self:Wnd("Btn_VehicleBreakOut", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnTeamInfo = self:Wnd("Btn_TeamInfo", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnRechallenge = self:Wnd("Btn_Rechallenge", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
  self._wtBtnCancelParkour = self:Wnd("Btn_CancelParkour", UIWidgetBase):Wnd("DFMButton_22", UIWidgetBase)
end

-- Original source @SystemSettingHDEntrance.lua, lines 234-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:_BindBtnEvent]
SystemSettingHDEntrance.BindBtnEvent = function(self)
  self._wtBtnReturn:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.Return)
  self._wtBtnSettings:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.Settings)
  self._wtBtnLeaveBattle:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.LeaveBattle)
  self._wtBtnLeaveRange:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.LeaveRange)
  self._wtBtnBackToModeHall:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.BackToModeHall)
  self._wtBtnQuitGame:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.QuitGame)
  self._wtBtnOpenGMPanel:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.OpenGMPanel)
  self._wtBtnOpenImGuiPanel:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.OpenImGuiPanel)
  self._wtBtnStopPIE:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.StopPIE)
  self._wtSafeHouseBreakOut:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.SafeHouseBreakOut)
  self._wtBtnRedeploy:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.BattleFieldKillSelfRedeploy)
  self._wtBtnVoiceReport:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.ReportVoice)
  self._wtBtnLogUpload:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.LogUpload)
  self._wtBtnBreakOut:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.BreakOut)
  self._wtBtnVehicleBreakOut:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.VehicleBreakOut)
  self._wtBtnTeamInfo:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.TeamInfo)
  self._wtBtnRechallenge:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.Rechallenge)
  self._wtBtnCancelParkour:Event("OnClicked", self._OnClickBtn, self, EscEntrancePanelBtnType.CancelParkour)
end

-- Original source @SystemSettingHDEntrance.lua, lines 255-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:OnShowBegin]
SystemSettingHDEntrance.OnShowBegin = function(self)
  Module.SystemSetting.Config.Event.evtSystemSettingHDEntraceOnShowBegin:Invoke()
  self:_SetGamepadNavigation(true)
  local _wtReturnBtn = self:Wnd("Btn_Return", UIWidgetBase)
  if _wtReturnBtn then
    self._wtGamepadKeyIcon = _wtReturnBtn:Wnd("WBP_CommonKeyIcon1", HDKeyIconBox)
    if self._wtGamepadKeyIcon then
      self._wtGamepadKeyIcon:InitByDisplayInputActionName("Back", true, 0.0, false)
    end
  end
  local bTeamInfoNeedShow = true
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  local bIsMP = gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Conquest
  if not bIsMP then
    local playerState = Facade.GameFlowManager:GetPlayerState()
    if isvalid(playerState) and #playerState.MemberInfoList <= 1 then
      bTeamInfoNeedShow = false
    end
  end
  if UGPBattleFieldSystem.Get(GetWorld()).bIsInObserverMode then
    bTeamInfoNeedShow = false
  end
  bTeamInfoNeedShow = bTeamInfoNeedShow and not Facade.GameFlowManager:HasHUDState("GHS_RedeployView")
  if bTeamInfoNeedShow then
    self._wtBtnTeamInfo:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtBtnTeamInfo:SetVisibility(ESlateVisibility.Collapsed)
  end
  local character = InGameController:Get():GetGPCharacter()
  if self._wtBtnVehicleBreakOut ~= nil and isvalid(character) then
    if character:GetVehicle() ~= nil and bIsMP then
      self._wtBtnVehicleBreakOut:SetVisibility(ESlateVisibility.Visible)
    else
      self._wtBtnVehicleBreakOut:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @SystemSettingHDEntrance.lua, lines 305-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:OnShow]
SystemSettingHDEntrance.OnShow = function(self)
  UDFMGameGPM.BeginExtTag("EXCLUDE_SystemSettingHDEntrance")
  UDFMGameGPM.BeginExclude()
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    baseHud:AddHudOrState("GHS_EscPanel", nil, false)
  else
    local hudStateManager = UE.HUDStateManager.Get(GetWorld())
    if hudStateManager then
      hudStateManager:AddState(UE.GameHUDSate.GHS_EscPanel, true)
    end
  end
end

-- Original source @SystemSettingHDEntrance.lua, lines 319-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:OnHide]
SystemSettingHDEntrance.OnHide = function(self)
  UDFMGameGPM.EndExtTag("EXCLUDE_SystemSettingHDEntrance")
  UDFMGameGPM.EndExclude()
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    baseHud:RemoveHudOrState("GHS_EscPanel", false, false)
  else
    local hudStateManager = UE.HUDStateManager.Get(GetWorld())
    if hudStateManager then
      hudStateManager:RemoveState(UE.GameHUDSate.GHS_EscPanel, true)
    end
  end
  Module.SystemSetting.Config.Event.evtSystemSettingHDEntranceOnHideBegin:Invoke()
end

-- Original source @SystemSettingHDEntrance.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:OnHideBegin]
SystemSettingHDEntrance.OnHideBegin = function(self)
  self:_SetGamepadNavigation(false)
end

-- Original source @SystemSettingHDEntrance.lua, lines 341-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:OnClose]
SystemSettingHDEntrance.OnClose = function(self)
  Module.SystemSetting.Config.Event.evtSystemSettingHDEntranceOnHideBegin:Invoke()
  self:_SetGamepadNavigation(false)
  UDFMGameplayDelegates.Get(GetWorld()).BreakthroughOnClientRedeployStateChanged:Remove(self.OnClientRedeployStateChanged, self)
end

-- Original source @SystemSettingHDEntrance.lua, lines 350-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:_GetLeaveBattleWindowContent]
SystemSettingHDEntrance.GetLeaveBattleWindowContent = function(self)
  local character = InGameController:Get():GetGPCharacter()
  local gameMode = UGameplayStatics.GetGameState(GetWorld()).DFMGamePlayerMode
  local matchMode = Server.GameModeServer:GetMatchMode()
  local bIsDefaultStr = self:IsDefaultQuitStr(character, gameMode, matchMode)
  local quitStr = ""
  if bIsDefaultStr then
    quitStr = Module.SystemSetting.Config.Loc.Quit
    return quitStr
  end
  local param = {
    Quit = Module.SystemSetting.Config.Loc.Quit,
    DeductPoint = Module.SystemSetting.Config.Loc.DeductPoint
  }
  quitStr = StringUtil.Key2StrFormat(Module.SystemSetting.Config.Loc.ConfirmQuitGame, param)
  return quitStr
end

-- Original source @SystemSettingHDEntrance.lua, lines 368-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:IsDefaultQuitStr]
SystemSettingHDEntrance.IsDefaultQuitStr = function(self, character, gameMode, matchMode)
  if not IsBuildRegionCN() then
    return true
  end
  if InGameController:Get():IsVictoryUniteMatch() then
    return false
  end
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game and matchMode.game_rule == MatchGameRule.SOLChallengeRule then
    return false
  end
  if character and gameMode == EDFMGamePlayMode.GamePlayMode_SOL then
    if matchMode.game_rule == MatchGameRule.SOLGameRule then
      if character:IsImpendingDeath() or character:IsDead() then
        return true
      end
    elseif matchMode.game_rule == MatchGameRule.ArenaGameRule then
      return false
    else
      return true
    end
  end
  if character and (gameMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or gameMode == EDFMGamePlayMode.GamePlayMode_Conquest) then
    return true
  end
  return false
end

-- Original source @SystemSettingHDEntrance.lua, lines 397-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:_OnClickBtn]
SystemSettingHDEntrance.OnClickBtn = function(self, btnType)
  loginfo("SystemSettingHDEntrance:_OnClickBtn, BtnType", btnType)
  if btnType == EscEntrancePanelBtnType.Return then
    SystemSettingLogic.HideSystemSettingHDEntrance()
    self:Hide(true, false)
    return
  end
  if btnType == EscEntrancePanelBtnType.Settings then
    SystemSettingLogic.HideSystemSettingHDEntrance()
    SystemSettingLogic.OpenSystemSettingHDMainView()
    return
  end
  if btnType == EscEntrancePanelBtnType.TeamInfo then
    SystemSettingLogic.HideSystemSettingHDEntrance()
    local baseHud = UE.BaseHUD.GetHUD(GetWorld(), 0)
    if baseHud and baseHud:IsUseNewHudFramework() then
      baseHud:AddHudOrState("TeamInfoHUDView", nil, false)
    else
      baseHud:ShowPanel("TeamInfoHUDView", baseHud)
    end
  end
  if btnType == EscEntrancePanelBtnType.LeaveRange then
    SystemSettingLogic.HideSystemSettingHDEntrance()
    Module.Range:LeaveRange()
    return
  end
  if btnType == EscEntrancePanelBtnType.LeaveBattle then
    local leaveBattleTxt = self:_GetLeaveBattleWindowContent()
    local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
    local confirmTxt = Module.SystemSetting.Config.Loc.HDEntrance.confirm
    self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(leaveBattleTxt, CreateCallBack(self._LeaveBattle, self), nil, cancelTxt, confirmTxt)
    return
  end
  if btnType == EscEntrancePanelBtnType.BackToModeHall then
    if Module.Guide:IsInNewPlayerMatch() then
      LogAnalysisTool.SignButtonClicked(10150003)
    end
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.ConfirmReturnToModeHall, function()
      if Module.Guide:IsInNewPlayerMatch() then
        LogAnalysisTool.SignButtonClicked(10150004)
      end
      Module.IrisSafeHouse:EnterModeHallFlow()
      SystemSettingLogic.HideSystemSettingHDEntrance()
    end)
    return
  end
  if btnType == EscEntrancePanelBtnType.QuitGame then
    Module.SystemSetting:RequestQuitGame(false)
    return
  end
  if btnType == EscEntrancePanelBtnType.OpenGMPanel then
    SystemSettingLogic.HideSystemSettingHDEntrance()
    Module.GM:OpenGMMainPanel(Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game and not ItemOperaTool.bInSettlement)
    return
  end
  if btnType == EscEntrancePanelBtnType.OpenImGuiPanel then
    SystemSettingLogic.HideSystemSettingHDEntrance()
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "ImGui.ShowQuickAccessSideMenu")
    return
  end
  if btnType == EscEntrancePanelBtnType.StopPIE then
    local localPC = UGameplayStatics.GetPlayerController(GetWorld(), 0)
    localPC.GPInputManager:ProcessStopPIE()
    return
  end
  if btnType == EscEntrancePanelBtnType.SafeHouseBreakOut then
    SystemSettingLogic.HideSystemSettingHDEntrance()
    Module.IrisSafeHouse:TeleportTo3DSafeHouseDefaultLoc()
    return
  end
  if btnType == EscEntrancePanelBtnType.BattleFieldKillSelfRedeploy then
    SystemSettingLogic.HideSystemSettingHDEntrance()
    local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
    if not isvalid(localCtrl) then
      return
    end
    local BreakthroughCharacter = localCtrl:GetPawn()
    if not isvalid(BreakthroughCharacter) then
      return
    end
    if type(BreakthroughCharacter.CanKillSelf) == "function" and BreakthroughCharacter:CanKillSelf(false) == false then
      return
    end
    if type(BreakthroughCharacter.KillSelfRedeployInSetting) == "function" then
      BreakthroughCharacter:KillSelfRedeployInSetting(false)
    end
    return
  end
  if btnType == EscEntrancePanelBtnType.ReportVoice then
    Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingReportVoice)
    SystemSettingLogic.HideSystemSettingHDEntrance()
    return
  end
  if btnType == EscEntrancePanelBtnType.LogUpload then
    Server.LogUploadServer:RequestLogUpload()
    return
  end
  if btnType == EscEntrancePanelBtnType.BreakOut then
    local character = InGameController:Get():GetGPCharacter()
    if isvalid(character) then
      character:ClientResetWalkingPosition(false)
      SystemSettingLogic.HideSystemSettingHDEntrance()
    end
    return
  end
  if btnType == EscEntrancePanelBtnType.Rechallenge then
    if Module.Guide:IsInNewPlayerMatch() then
      LogAnalysisTool.SignButtonClicked(10150001)
      Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.ConfirmRechallenge, function()
        LogAnalysisTool.SignButtonClicked(10150002)
        SystemSettingLogic.HideSystemSettingHDEntrance()
        Module.Settlement:QuitGame()
      end)
    end
    return
  end
  if btnType == EscEntrancePanelBtnType.VehicleBreakOut then
    local character = InGameController:Get():GetGPCharacter()
    if isvalid(character) then
      character:TryTeleportVehicleToLegalTransform()
      SystemSettingLogic.HideSystemSettingHDEntrance()
    end
    return
  end
  if btnType == EscEntrancePanelBtnType.CancelParkour then
    local character = InGameController:Get():GetGPCharacter()
    if isvalid(character) then
      local interactComp = character.InteractorComponent
      if isvalid(interactComp) then
        interactComp:ServerTry2AbandonCurrentParkour()
      end
    end
    SystemSettingLogic.HideSystemSettingHDEntrance()
    Timer.DelayCall(0.3, function()
      if isvalid(character) then
        local parkourStart = character.InteractorComponent and character.InteractorComponent.Interactor_ParkourStart
        if isvalid(parkourStart) and parkourStart.MulticastOnFinishParkour then
          logerror("SystemSettingMainView:_OnSOLCancelParkour(), Do fake MulticastOnFinishParkour")
          local parkourProgress = FParkourProgress()
          parkourProgress.PlayerUin = character:GetUin()
          parkourStart:MulticastOnFinishParkour(parkourProgress)
        end
      end
    end)
    return
  end
end

-- Original source @SystemSettingHDEntrance.lua, lines 601-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:_LeaveBattle]
SystemSettingHDEntrance.LeaveBattle = function(self)
  self:_SetGamepadNavigation(false)
  SystemSettingLogic.HideSystemSettingHDEntrance()
  loginfo("[george] _LeaveBattle()")
  if not self._bOnceLeaveBattle then
    Module.Settlement:QuitGame()
    self._bOnceLeaveBattle = true
  end
end

-- Original source @SystemSettingHDEntrance.lua, lines 618-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:OnNavBack]
SystemSettingHDEntrance.OnNavBack = function(self)
  logwarning("SystemSettingMainView:OnNavBack()")
  SystemSettingLogic.HideSystemSettingHDEntrance()
  self:Hide(true, false)
  return true
end

-- Original source @SystemSettingHDEntrance.lua, lines 627-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:OnClientRedeployStateChanged]
SystemSettingHDEntrance.OnClientRedeployStateChanged = function(self, InRedeployState)
  self:UpdateRedeployButtonVisible()
end

-- Original source @SystemSettingHDEntrance.lua, lines 632-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:UpdateRedeployButtonVisible]
SystemSettingHDEntrance.UpdateRedeployButtonVisible = function(self)
  if isvalid(self._wtBtnRedeploy) == false then
    return
  end
  local bCanClick = self:GetRedeployBtnCanClick()
  self._wtBtnRedeploy:SetIsEnabled(bCanClick)
end

-- Original source @SystemSettingHDEntrance.lua, lines 642-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:GetRedeployBtnCanClick]
SystemSettingHDEntrance.GetRedeployBtnCanClick__L642_681 = function(self)
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if isvalid(gameState) == false then
    return false
  end
  local GM = gameState.DFMGamePlayerMode
  if GM ~= EDFMGamePlayMode.GamePlayMode_Breakthrough and GM ~= EDFMGamePlayMode.GamePlayMode_Conquest then
    return false
  end
  if Server.IrisSafeHouseServer.bIsInRange then
    return false
  end
  local dfmCharacter = GetInGameController():GetGPCharacter()
  if isinvalid(dfmCharacter) then
    logerror("UpdateRedeployButtonVisible isinvalid dfmCharacter")
    return false
  end
  local redeployComponent = UE.GameplayBlueprintHelper.FindComponentByClass(dfmCharacter, UE.DFMRedeployComponent)
  if isinvalid(redeployComponent) then
    logerror("UpdateRedeployButtonVisible isinvalid redeployComponent")
    return false
  end
  local clientCurState = redeployComponent.ClientCurState
  if clientCurState >= ERedeployStateFuture.FallDown and clientCurState <= ERedeployStateFuture.TurnCameraToSelf then
    return false
  end
  return true
end

-- Original source @SystemSettingHDEntrance.lua, lines 683-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:_GetTeamOtherMembers]
SystemSettingHDEntrance.GetTeamOtherMembers = function(self, currentGameFlow)
  local members = {}
  if currentGameFlow == EGameFlowStageType.Game then
    local playerState = InGameController:Get():GetPlayerState()
    local allMembers = playerState and playerState.MemberInfoList or {}
    if 1 < #allMembers then
      local myId = playerState.Uin
      for i = 1, #allMembers do
        if myId ~= allMembers[i].PlayerUin then
          local member = {
            PlayerID = allMembers[i].PlayerUin,
            PlayerName = isvalid(allMembers[i].PS) and allMembers[i].PS:GetPlayerName() or ""
          }
          table.insert(members, member)
        end
      end
    end
    if DebugLogic.reportSelf then
      local member = {
        PlayerID = playerState.Uin,
        PlayerName = "test self"
      }
      table.insert(members, member)
    end
  end
  return members
end

-- Original source @SystemSettingHDEntrance.lua, lines 713-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDEntrance][string:_SetGamepadNavigation]
SystemSettingHDEntrance.SetGamepadNavigation = function(self, enabled)
  if enabled then
    if not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtBtnContianer, self, "Hittest")
      self._wtNavGroup:AddNavWidgetToArray(self._wtBtnContianer)
      self._wtNavGroup:MarkIsStackControlGroup()
      WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self, WidgetUtil.ENavConfigPriority.UI_Pop)
      WidgetUtil.WrapNavBoundary(self._wtNavGroup, {
        EUINavigation.Up,
        EUINavigation.Down
      })
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
    end
  elseif self._wtNavGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self._wtNavGroup = nil
  end
end

return SystemSettingHDEntrance
