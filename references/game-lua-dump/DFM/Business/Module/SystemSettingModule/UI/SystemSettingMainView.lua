-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView
-- Debug sources: @SystemSettingMainView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingMainView = {}

-- Original source @SystemSettingMainView.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:GetRedeployBtnCanClick].<upvalue:GetInGameController>
SystemSettingMainView.GetRedeployBtnCanClick = function()
  return InGameController:Get()
end

-- Original source @SystemSettingMainView.lua, lines 45-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:Ctor]
SystemSettingMainView.Ctor = function(self)
  loginfo("SystemSettingMainView:Ctor")
  self._wtRootMain = self:Wnd("wtRootPanel", UIWidgetBase)
  self._tabType = 1
  self._wtResetPanel = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self._wtBtnReset = self:Wnd("Button_108", DFCommonButtonOnly)
  self._wtBtnReset:Event("OnClicked", self._OnResetBtnClick, self)
  self._wtExitSafehouse3DBtn = self:Wnd("wtExitSafehouse3DBtn", DFCommonButtonOnly)
  self._wtExitSafehouse3DBtn:Event("OnClicked", self._OnExitSafehouse3DBtnClicked, self)
  self._wtResourceFixBtn = self:Wnd("wtResourceFix", DFCommonButtonOnly)
  self._wtResourceFixBtn:Event("OnClicked", self._OnResourceFixedClick, self)
  self._wtExitRangeBtn = self:Wnd("wtExitRangeBtn", DFCommonButtonOnly)
  self._wtExitRangeBtn:Event("OnClicked", self._OnExitRangeBtnClicked, self)
  self._bIsCollectionRoomBtn = false
  self._wtReturnToModeHallBtn = self:Wnd("wtBtn_QuitGameReturn", DFCommonButtonOnly)
  self._wtReturnToModeHallBtn:Event("OnClicked", self._OnReturnToModeHallBtnClicked, self)
  self._wtLeavePreviewBtn = self:Wnd("WBP_DFCommonButtonV3S1", DFCommonButtonOnly)
  self._wtLeavePreviewBtn:Event("OnClicked", self._OnLeavePreviewRoomBtnClicked, self)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  self._isOffset = false
  self._wtBtnBack = self:Wnd("WBP_CommonButtonBack", UIWidgetBase):Wnd("BackButton", UIButton)
  self._wtBtnBack:Event("OnClicked", self._OnBackBtnClick, self)
  self:Wnd("WBP_CommonButtonBack", UIWidgetBase):Wnd("Text_Back", UITextBlock):SetText(SystemConfig.Loc.SettingTxt)
  self._wtBugBtn_Disengage = self:Wnd("wtBugBtn_Disengage", DFCommonButtonOnly)
  self._wtBugBtn_Disengage:Event("OnClicked", self._OnDisengage, self)
  self._wtVehicleBreakBtn = self:Wnd("wtVehicleBreakBtn", DFCommonButtonOnly)
  self._wtVehicleBreakBtn:Event("OnClicked", self._OnVehicleBreak, self)
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    self._wtBugBtn_Disengage:Visible()
  else
    self._wtBugBtn_Disengage:Collapsed()
  end
  self._wtQuitLoginBtn = self:Wnd("wtQuitLoginBtn", DFCommonButtonOnly)
  self._wtQuitLoginBtn:Event("OnClicked", self._OnQuitGameClick, self)
  local WorldName = tostring(UGPGameplayStatics.GetWorldName(GetWorld()))
  if WorldName == "Intro" then
    self._wtQuitLoginBtn:SetVisibility(ESlateVisibility.Collapsed)
  end
  self._wtBugBtn = self:Wnd("wtBugBtn", DFCommonButtonOnly)
  self._wtBugBtn:Event("OnClicked", self._ShowBug, self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    if curSubStage == ESubStage.SafeHouse3D then
      self._wtBugBtn:Visible()
    else
      self._wtBugBtn:Collapsed()
    end
  else
    if Module.Guide:IsInNewPlayerMatch() then
      self._wtReturnToModeHallBtn:SelfHitTestInvisible()
    else
      self._wtReturnToModeHallBtn:Collapsed()
    end
    self._wtBugBtn:Collapsed()
  end
  self._wtCloudBtn = self:Wnd("wtCloudBtn", DFCommonButtonOnly)
  self._wtCloudBtn:Event("OnClicked", self._OnOpenCloudPanelClick, self)
  self._wtKillSelf = self:Wnd("wtKillSelf", DFCommonButtonOnly)
  self._wtKillSelf:Event("OnClicked", self._OnBreakthroughKillSelfClick, self)
  self._wtCancelParkour = self:Wnd("wtCancelParkour", DFCommonButtonOnly)
  self._wtCancelParkour:Event("OnClicked", self._OnSOLCancelParkour, self)
  local isInGame = curGameFlow == EGameFlowStageType.Game
  self._wtAccountBtn = self:Wnd("wtAccountBtn", DFCommonButtonOnly)
  self._wtAccountBtn:Event("OnClicked", self._OnAccountBtnClicked, self)
  if not IsBuildRegionCN() and (IsBuildRegionGlobal() or Module.AccountBind:ShouldShowAccountBind()) and not isInGame then
    self._wtAccountBtn:Visible()
  else
    self._wtAccountBtn:Collapsed()
  end
  self._clientBaseSetting = UClientBaseSetting.Get()
  self._clientControlSetting = UClientControlSetting.Get()
  self._clientSensitivitySetting = UClientSensitivitySetting.Get()
  self._clientVehicleSetting = UClientVehicleSetting.Get()
  self._lastSelectedButton = nil
  self._wtGroupTab = self:Wnd("wtGroupBox", DFCommonMainTabList)
  self._wtCustomerServicesBtn = self:Wnd("WBP_Common_TopBarV1_CustomerService_Item", UIWidgetBase)
  self._selectMap = {
    [SystemConfig.ESystemSettingPanel.SetMode] = SystemConfig.ESystemSettingPanel.SetMode,
    [SystemConfig.ESystemSettingPanel.BaseSetting] = SystemConfig.ESystemSettingPanel.BaseSetting,
    [SystemConfig.ESystemSettingPanel.ControlSetting] = SystemConfig.ESystemSettingPanel.ControlSetting,
    [SystemConfig.ESystemSettingPanel.HeroPreferenceSetting] = SystemConfig.ESystemSettingPanel.HeroPreferenceSetting,
    [SystemConfig.ESystemSettingPanel.SensititySetting] = SystemConfig.ESystemSettingPanel.SensititySetting,
    [SystemConfig.ESystemSettingPanel.SystemSetting] = SystemConfig.ESystemSettingPanel.SystemSetting,
    [SystemConfig.ESystemSettingPanel.ComminicateSetting] = SystemConfig.ESystemSettingPanel.ComminicateSetting,
    [SystemConfig.ESystemSettingPanel.DisplaySetting] = SystemConfig.ESystemSettingPanel.DisplaySetting,
    [SystemConfig.ESystemSettingPanel.VeHicleSetting] = SystemConfig.ESystemSettingPanel.VeHicleSetting,
    [SystemConfig.ESystemSettingPanel.PufferDownloadSetting] = SystemConfig.ESystemSettingPanel.PufferDownloadSetting,
    [SystemConfig.ESystemSettingPanel.LanguageSetting] = SystemConfig.ESystemSettingPanel.LanguageSetting,
    [SystemConfig.ESystemSettingPanel.PrivacySetting] = SystemConfig.ESystemSettingPanel.PrivacySetting,
    [SystemConfig.ESystemSettingPanel.OtherSetting] = SystemConfig.ESystemSettingPanel.OtherSetting
  }
  if Module.Guide:IsInNewPlayerMatch() or Module.Guide:IsInNewPlayerMap() then
    self._uiNavIDList = {
      UIName2ID.SystemSettingBasePanel,
      UIName2ID.SystemSettingSensitityPanel,
      UIName2ID.SystemSettingSystemSettingPanel,
      UIName2ID.SystemSettingComminicatePanel,
      UIName2ID.SystemSettingDisplayPanel,
      UIName2ID.SystemSettingVehiclePanel
    }
    self._tabTable = {
      {
        keyText = SystemConfig.Loc.BaseSettingTxt
      },
      {
        keyText = SystemConfig.Loc.SensititySettingTxt
      },
      {
        keyText = SystemConfig.Loc.SystemSettingTxt
      },
      {
        keyText = SystemConfig.Loc.ComminicateSettingTxt
      },
      {
        keyText = SystemConfig.Loc.DisplaySettingTxt
      },
      {
        keyText = SystemConfig.Loc.VeHicleSettingTxt
      }
    }
  else
    self._uiNavIDList = {
      UIName2ID.SystemSettingBasePanel,
      UIName2ID.SystemSettingControlPanel,
      UIName2ID.SystemSettingHeroPreferencePanel,
      UIName2ID.SystemSettingSensitityPanel,
      UIName2ID.SystemSettingSystemSettingPanel,
      UIName2ID.SystemSettingComminicatePanel,
      UIName2ID.SystemSettingDisplayPanel,
      UIName2ID.SystemSettingVehiclePanel
    }
    self._tabTable = {
      {
        keyText = SystemConfig.Loc.BaseSettingTxt
      },
      {
        keyText = SystemConfig.Loc.ControlSettingTxt
      },
      {
        keyText = SystemConfig.Loc.HeroPreferenceTxt
      },
      {
        keyText = SystemConfig.Loc.SensititySettingTxt
      },
      {
        keyText = SystemConfig.Loc.SystemSettingTxt
      },
      {
        keyText = SystemConfig.Loc.ComminicateSettingTxt
      },
      {
        keyText = SystemConfig.Loc.DisplaySettingTxt
      },
      {
        keyText = SystemConfig.Loc.VeHicleSettingTxt
      }
    }
  end
  self:_InitDynamicBtns()
  self._wtGroupTab:SetCallback(self._FetchSettingSystemByTab, self)
  if DFHD_LUA == 1 then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary)
  else
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    self._wtQuitLoginBtn:SetMainTitle(Module.SystemSetting.Config.Loc.QuitLogin)
  elseif Module.Guide:IsInNewPlayerMatch() then
    self._wtQuitLoginBtn:SetMainTitle(Module.SystemSetting.Config.Loc.ReChallenge)
  else
    self._wtQuitLoginBtn:SetMainTitle(Module.SystemSetting.Config.Loc.BtnQuitGame)
  end
  logwarning("SystemSettingMainView Customer Services")
  local CustomerServicesEntranceType = import("ECustomerServicesEntranceType")
  if CustomerServicesEntranceType and CustomerServicesEntranceType.SettingPage then
    if Module.CustomerServices:CheckEntranceEnable(CustomerServicesEntranceType.SettingPage) then
      self._wtCustomerServicesBtn:Visible()
    else
      self._wtCustomerServicesBtn:Collapsed()
    end
    self._wtCustomerServicesBtn:OnInitExtraData(CustomerServicesEntranceType.SettingPage)
  end
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtResetSystemSetting, self._UpdateSysetemSettingPanel, self)
end

-- Original source @SystemSettingMainView.lua, lines 238-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_UpdateSysetemSettingPanel]
SystemSettingMainView.UpdateSysetemSettingPanel = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtRootMain)
  Facade.UIManager:SwitchSubUIByIndex(self, self._tabType, self._wtRootMain)
end

-- Original source @SystemSettingMainView.lua, lines 243-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_InitDynamicBtns]
SystemSettingMainView.InitDynamicBtns = function(self)
  loginfo("SystemSettingMainView:_InitDynamicBtns()")
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  if currentGameFlow ~= EGameFlowStageType.ModeHall and curSubStage ~= ESubStage.Range and curSubStage ~= ESubStage.PreviewRoom and not ItemOperaTool.bIsInCollectionRoom and Facade.GameFlowManager:CheckIsInFrontEnd() then
    table.insert(self._tabTable, 1, {
      keyText = SystemConfig.Loc.ModelSettingTxt
    })
    table.insert(self._uiNavIDList, 1, UIName2ID.SystemSettingSetMode)
  else
    self:ResetIndex(SystemConfig.ESystemSettingPanel.SetMode, -1)
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    table.insert(self._uiNavIDList, UIName2ID.SystemSettingLitePackagePanel)
    table.insert(self._tabTable, {
      keyText = SystemConfig.Loc.LitePackageSettingTxt
    })
  else
    self:ResetIndex(SystemConfig.ESystemSettingPanel.PufferDownloadSetting, -1)
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    table.insert(self._uiNavIDList, UIName2ID.SystemSettingLanguagePanel)
    table.insert(self._tabTable, {
      keyText = SystemConfig.Loc.LanguageSettingTxt
    })
  else
    self:ResetIndex(SystemConfig.ESystemSettingPanel.LanguageSetting, -1)
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    table.insert(self._tabTable, {
      keyText = SystemConfig.Loc.PrivacySettingTxt
    })
    table.insert(self._uiNavIDList, UIName2ID.SystemSettingPrivacy)
  else
    self:ResetIndex(SystemConfig.ESystemSettingPanel.PrivacySetting, -1)
  end
  if not VersionUtil.IsShipping() then
    table.insert(self._tabTable, {
      keyText = SystemConfig.Loc.OtherSettingTxt
    })
    table.insert(self._uiNavIDList, UIName2ID.SystemSettingOtherPanel)
  else
    self:ResetIndex(SystemConfig.ESystemSettingPanel.OtherSetting, -1)
  end
  Facade.UIManager:RegSwitchSubUI(self, self._uiNavIDList)
end

-- Original source @SystemSettingMainView.lua, lines 296-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnDisengage]
SystemSettingMainView.OnDisengage = function(self)
  local character = InGameController:Get():GetGPCharacter()
  if isvalid(character) then
    character:ClientResetWalkingPosition(false)
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @SystemSettingMainView.lua, lines 306-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnVehicleBreak]
SystemSettingMainView.OnVehicleBreak = function(self)
  local character = InGameController:Get():GetGPCharacter()
  if isvalid(character) then
    character:TryTeleportVehicleToLegalTransform()
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @SystemSettingMainView.lua, lines 323-393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_GetQuitConfirmInfo]
SystemSettingMainView.GetQuitConfirmInfo = function(self)
  if Module.Guide:IsInNewPlayerMatch() then
    local function fTryQuit()
      LogAnalysisTool.SignButtonClicked(20150001)
    end
    
    local function fConfirm()
      LogAnalysisTool.SignButtonClicked(20150002)
    end
    
    return {
      logType = "NewPlayerMatch",
      overrideMsg = Module.SystemSetting.Config.Loc.ConfirmRechallenge,
      tryQuitCallback = fTryQuit,
      confirmCallback = fConfirm
    }
  end
  if not IsBuildRegionCN() then
    return {logType = "NotCN"}
  end
  local character = InGameController:Get():GetGPCharacter()
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  local gameMode = gameState.DFMGamePlayerMode
  local subMode = gameState.DFMGamePlayerSubMode
  local matchMode = Server.GameModeServer:GetMatchMode()
  if InGameController:Get():IsVictoryUniteMatch() then
    return {
      logType = "VictoryUnite",
      penaltyMsg = true
    }
  elseif Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game and matchMode.game_rule == MatchGameRule.SOLChallengeRule then
    return {
      logType = "SOLChallenge",
      penaltyMsg = true
    }
  elseif character and gameMode == EDFMGamePlayMode.GamePlayMode_SOL then
    if matchMode.game_rule == MatchGameRule.SOLGameRule then
      if character:IsImpendingDeath() or character:IsDead() then
        return {
          logType = "SOLGameRule_Dead"
        }
      else
        return {
          logType = "SOLGameRule_Alive",
          penaltyMsg = true
        }
      end
    elseif matchMode.game_rule == MatchGameRule.ArenaGameRule then
      return {logType = "SOLArena", penaltyMsg = true}
    elseif subMode == EDFMGamePlaySubMode.GamePlaySubMode_PeakRanks then
      return {
        logType = "SOLPeakRanks",
        penaltyMsg = Module.SystemSetting.Config.Loc.DeductPointSOLPeak
      }
    else
      return {
        logType = "NonSOLGameRule"
      }
    end
  elseif character and (gameMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or gameMode == EDFMGamePlayMode.GamePlayMode_Conquest) then
    return {
      logType = "Battlefield"
    }
  else
    return {
      logType = "OtherMode(" .. tostring(gameMode) .. "," .. tostring(matchMode.game_rule) .. ")",
      penaltyMsg = true
    }
  end
end

-- Original source @SystemSettingMainView.lua, lines 395-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnQuitGameClick]
SystemSettingMainView.OnQuitGameClick = function(self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.ConfirmQuitLogin, function()
      Module.Login:BackToLogin()
    end)
    return
  end

  local function ShowConfirmWindow(logTypeStr, msgStr, tryQuitCallback, confirmCallback)
    loginfo("SystemSettingMainView: TryQuit " .. logTypeStr)
    if tryQuitCallback then
      tryQuitCallback()
    end
    Module.CommonTips:ShowConfirmWindow(msgStr, function()
      loginfo("SystemSettingMainView: ConfirmQuit " .. logTypeStr)
      Module.IrisSafeHouse:SendModeHallLogOnQuit()
      Module.Settlement:QuitGame()
      if confirmCallback then
        confirmCallback()
      end
    end)
  end

  local function ShowConfirmWindowWithPenalty(logTypeStr, msgStr, penaltyStr, tryQuitCallback, confirmCallback)
    local param = {Quit = msgStr, DeductPoint = penaltyStr}
    local str = StringUtil.Key2StrFormat(Module.SystemSetting.Config.Loc.ConfirmQuitGame, param)
    return ShowConfirmWindow(logTypeStr, str, tryQuitCallback, confirmCallback)
  end

  local info = self:_GetQuitConfirmInfo()
  local msg = info.overrideMsg or Module.SystemSetting.Config.Loc.Quit
  if info.penaltyMsg ~= nil then
    local penaltyMsg = info.penaltyMsg == true and Module.SystemSetting.Config.Loc.DeductPoint or info.penaltyMsg
    ShowConfirmWindowWithPenalty(info.logType, msg, penaltyMsg, info.tryQuitCallback, info.confirmCallback)
  else
    ShowConfirmWindow(info.logType, msg, info.tryQuitCallback, info.confirmCallback)
  end
end

-- Original source @SystemSettingMainView.lua, lines 442-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OpenXinyongH5]
SystemSettingMainView.OpenXinyongH5 = function(self)
  local H5Str = "https://gamecredit.qq.com/static/games/index.htm?rolename=%s"
  local nickName = string.urlencode(Server.RoleInfoServer.nickName)
  local url = string.format(H5Str, nickName)
  Module.GCloudSDK:OpenUrl(url, 3)
end

-- Original source @SystemSettingMainView.lua, lines 450-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_ShowBug]
SystemSettingMainView.ShowBug = function(self)
  if not Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    return
  end
  Module.IrisSafeHouse:TeleportTo3DSafeHouseDefaultLoc()
end

-- Original source @SystemSettingMainView.lua, lines 461-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_ShowCloudBtn]
SystemSettingMainView.ShowCloudBtn = function(self)
  self._wtCloudBtn:Collapsed()
end

-- Original source @SystemSettingMainView.lua, lines 465-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnBreakthroughKillSelfClick]
SystemSettingMainView.OnBreakthroughKillSelfClick = function(self)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not isvalid(localCtrl) then
    return
  end
  local dfmCharacter = localCtrl:GetPawn()
  if not isvalid(dfmCharacter) then
    return
  end
  if not dfmCharacter.CanKillSelf then
    return
  end
  if dfmCharacter:CanKillSelf(false) == false then
    return
  end
  self:BP_BreakthroughKillSelf()
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingMainView.lua, lines 484-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnSOLCancelParkour]
SystemSettingMainView.OnSOLCancelParkour = function(self)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not isvalid(localCtrl) then
    return
  end
  local dfmCharacter = localCtrl:GetPawn()
  if not isvalid(dfmCharacter) then
    return
  end
  local interactComp = dfmCharacter.InteractorComponent
  if not isvalid(interactComp) then
    return
  end
  if not isvalid(interactComp.ServerTry2AbandonCurrentParkour) then
    return
  end
  interactComp:ServerTry2AbandonCurrentParkour()
  Timer.DelayCall(0.3, function()
    local parkourStart = interactComp.Interactor_ParkourStart
    if isvalid(parkourStart) and parkourStart.MulticastOnFinishParkour then
      logerror("SystemSettingMainView:_OnSOLCancelParkour(), Do fake MulticastOnFinishParkour")
      local parkourProgress = FParkourProgress()
      parkourProgress.PlayerUin = dfmCharacter:GetUin()
      parkourStart:MulticastOnFinishParkour(parkourProgress)
    end
  end)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingMainView.lua, lines 516-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnOpenCloudPanelClick]
SystemSettingMainView.OnOpenCloudPanelClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingProgramManage, nil, nil, self._tabType)
end

-- Original source @SystemSettingMainView.lua, lines 520-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:OnInitExtraData]
SystemSettingMainView.OnInitExtraData = function(self, openTabType, isOffset)
  self._isOffset = isOffset
  self._tabType = setdefault(self._selectMap[openTabType], 1)
  self:_ShowCloudBtn()
end

-- Original source @SystemSettingMainView.lua, lines 527-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_FetchSettingSystemByTab]
SystemSettingMainView.FetchSettingSystemByTab = function(self, mainIndex)
  self._tabType = mainIndex + 1
  if self._uiNavIDList[self._tabType] == UIName2ID.SystemSettingSetMode or self._uiNavIDList[self._tabType] == UIName2ID.SystemSettingLanguagePanel or self._uiNavIDList[self._tabType] == UIName2ID.SystemSettingPrivacy or self._uiNavIDList[self._tabType] == UIName2ID.SystemSettingLitePackagePanel then
    self._wtResetPanel:Collapsed()
  else
    self._wtResetPanel:Visible()
  end
  if self._uiNavIDList[self._tabType] == UIName2ID.SystemSettingLitePackagePanel then
    self._wtResourceFixBtn:SelfHitTestInvisible()
  else
    self._wtResourceFixBtn:Collapsed()
  end
  self:_ShowCloudBtn()
  Facade.UIManager:RemoveSubUIByParent(self, self._wtRootMain)
  Facade.UIManager:SwitchSubUIByIndex(self, mainIndex + 1, self._wtRootMain)
  Module.Guide:SendMsg(EGuideMsgSig.SystemSettingMainSwitchTab, self._tabType)
end

-- Original source @SystemSettingMainView.lua, lines 547-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:OnOpen]
SystemSettingMainView.OnOpen = function(self)
  self:SetSelectedModePanel()
  UDFMGameplayDelegates.Get(GetWorld()).BreakthroughOnClientRedeployStateChanged:Add(self.OnClientRedeployStateChanged, self)
end

-- Original source @SystemSettingMainView.lua, lines 554-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnBackBtnClick]
SystemSettingMainView.OnBackBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
  Module.LobbyDisplay.Config.Events.evtResetMobileLobbyMSAA:Invoke()
end

-- Original source @SystemSettingMainView.lua, lines 560-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:OnActivate]
SystemSettingMainView.OnActivate = function(self)
  loginfo("SystemSettingMainView:OnActivate")
  self:SetSelectedModePanel()
  Facade.UIManager:RegSwitchSubUI(self, self._uiNavIDList)
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    if curSubStage == ESubStage.SafeHouse3D then
      self._wtBugBtn:Visible()
    else
      self._wtBugBtn:Collapsed()
    end
  else
    if Module.Guide:IsInNewPlayerMatch() then
      self._wtReturnToModeHallBtn:SelfHitTestInvisible()
    else
      self._wtReturnToModeHallBtn:Collapsed()
    end
    self._wtBugBtn:Collapsed()
  end
end

-- Original source @SystemSettingMainView.lua, lines 582-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:OnDeactivate]
SystemSettingMainView.OnDeactivate = function(self)
  Facade.UIManager:UnRegSwitchSubUI(self)
  loginfo("SystemSettingMainView:OnDeactivate")
end

-- Original source @SystemSettingMainView.lua, lines 588-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:OnShow]
SystemSettingMainView.OnShow = function(self)
  Module.SystemSetting.Config.Event.evtSystemSettingMainUIOpen:Invoke()
  ULuaExtension.ReportLuaUIShow("SettingUp")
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

-- Original source @SystemSettingMainView.lua, lines 606-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnResetBtnClick]
SystemSettingMainView.OnResetBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingResetPanel)
end

-- Original source @SystemSettingMainView.lua, lines 610-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:OnClose]
SystemSettingMainView.OnClose = function(self)
  ULuaExtension.ReportLuaUIClose("SettingUp")
  Server.SystemSettingServer:AutoSaveSetting()
  Facade.UIManager:ClearSubUIByParent(self, self._wtRootMain)
  if self._clientBaseSetting and self._clientControlSetting and SystemSettingLogic.IsLogin() then
    Module.SystemSetting:SendAnalysisDataMobile()
  else
    logerror("LogAnalysisTool Data is nil!")
  end
  UDFMGameplayDelegates.Get(GetWorld()).BreakthroughOnClientRedeployStateChanged:Remove(self.OnClientRedeployStateChanged, self)
end

-- Original source @SystemSettingMainView.lua, lines 627-631.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnExitSafehouse3DBtnClicked]
SystemSettingMainView.OnExitSafehouse3DBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
  Module.IrisSafeHouse:Leave3DSafeHouse(true)
end

-- Original source @SystemSettingMainView.lua, lines 633-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:SetSelectedModePanel]
SystemSettingMainView.SetSelectedModePanel = function(self)
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  for k, v in ipairs(self._uiNavIDList) do
    if v == UIName2ID.SystemSettingSetMode then
      if curSubStage == ESubStage.SafeHouse3D or curSubStage == ESubStage.Range or curSubStage == ESubStage.PreviewRoom or ItemOperaTool.bIsInCollectionRoom then
        table.remove(self._uiNavIDList, 1)
        table.remove(self._tabTable, 1)
        self:ResetIndex(SystemConfig.ESystemSettingPanel.SetMode, -1)
      end
      return
    end
  end
  if currentGameFlow ~= EGameFlowStageType.ModeHall and Facade.GameFlowManager:CheckIsInFrontEnd() and curSubStage ~= ESubStage.SafeHouse3D and curSubStage ~= ESubStage.Range and curSubStage ~= ESubStage.PreviewRoom and not ItemOperaTool.bIsInCollectionRoom then
    table.insert(self._tabTable, 1, {
      keyText = SystemConfig.Loc.ModelSettingTxt
    })
    table.insert(self._uiNavIDList, 1, UIName2ID.SystemSettingSetMode)
    self:ResetIndex(SystemConfig.ESystemSettingPanel.SetMode, 1)
  end
end

-- Original source @SystemSettingMainView.lua, lines 660-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnResourceFixedClick]
SystemSettingMainView.OnResourceFixedClick = function(self)
  Module.LitePackage:SendDownloadSettingInfo("PackageFix", 2)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingResourceRepair)
end

-- Original source @SystemSettingMainView.lua, lines 668-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:ResetIndex]
SystemSettingMainView.ResetIndex = function(self, change, changeNum)
  local bChangeBegin = false
  for key, value in pairs(self._selectMap) do
    if key == change then
      bChangeBegin = true
    end
    if bChangeBegin then
      self._selectMap[key] = self._selectMap[key] + changeNum
    end
  end
end

-- Original source @SystemSettingMainView.lua, lines 681-689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnExitRangeBtnClicked]
SystemSettingMainView.OnExitRangeBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
  if self._bIsCollectionRoomBtn then
    Module.CollectionRoom:LeaveCollectionRoom(ECollectionRoomLeaveFrom.Setting)
    return
  end
  Module.Range:LeaveRange()
end

-- Original source @SystemSettingMainView.lua, lines 691-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnReturnToModeHallBtnClicked]
SystemSettingMainView.OnReturnToModeHallBtnClicked = function(self)
  LogAnalysisTool.SignButtonClicked(20150003)
  Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.ConfirmReturnToModeHall, function()
    LogAnalysisTool.SignButtonClicked(20150004)
    Module.IrisSafeHouse:EnterModeHallFlow()
  end)
end

-- Original source @SystemSettingMainView.lua, lines 703-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnLeavePreviewRoomBtnClicked]
SystemSettingMainView.OnLeavePreviewRoomBtnClicked = function(self)
  Module.PreviewRoom:LeavePreviewRoom()
end

-- Original source @SystemSettingMainView.lua, lines 708-780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:OnShowBegin]
SystemSettingMainView.OnShowBegin = function(self)
  PerfGearInst:ChangeFpsOp(ELowFpsType.EUI, ELowFpsOP.EHighToLow)
  local WorldName = tostring(UGPGameplayStatics.GetWorldName(GetWorld()))
  if WorldName ~= "Intro" then
    self._wtQuitLoginBtn:SetVisibility(ESlateVisibility.Visible)
  end
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  if curSubStage == ESubStage.SafeHouse3D then
    self._wtExitSafehouse3DBtn:Visible()
    self._wtQuitLoginBtn:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtExitSafehouse3DBtn:Collapsed()
  end
  if curSubStage == ESubStage.Range or ItemOperaTool.bIsInCollectionRoom then
    self._wtExitRangeBtn:Visible()
    self._wtQuitLoginBtn:SetVisibility(ESlateVisibility.Collapsed)
    self._wtKillSelf:Collapsed()
    if ItemOperaTool.bIsInCollectionRoom then
      self._bIsCollectionRoomBtn = true
      self._wtExitRangeBtn:SetMainTitle(Module.SystemSetting.Config.Loc.LeaveCollectionRoom)
    else
      self._bIsCollectionRoomBtn = false
      self._wtExitRangeBtn:SetMainTitle(Module.SystemSetting.Config.Loc.LeaveRange)
    end
  else
    self._wtExitRangeBtn:Collapsed()
  end
  if curSubStage == ESubStage.PreviewRoom then
    self._wtLeavePreviewBtn:Visible()
    self._wtQuitLoginBtn:SetVisibility(ESlateVisibility.Collapsed)
    self._wtKillSelf:Collapsed()
  else
    self._wtLeavePreviewBtn:Collapsed()
  end
  self._wtGroupTab:SetTabIndex(self._tabType - 1, true)
  self._wtGroupTab:FreshMainTabByDataList(self._tabTable)
  self:BindBackAction(self._OnBackBtnClick, self)
  local character = InGameController:Get():GetGPCharacter()
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  local bIsMP = gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Conquest
  if self._wtVehicleBreakBtn ~= nil and isvalid(character) then
    if character:GetVehicle() ~= nil and bIsMP then
      self._wtVehicleBreakBtn:SetVisibility(ESlateVisibility.Visible)
    else
      self._wtVehicleBreakBtn:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  local bInParkour = false
  if isvalid(character) then
    local interactComp = character.InteractorComponent
    if isvalid(interactComp) and isvalid(interactComp.Interactor_ParkourStart) then
      bInParkour = true
    end
  end
  if bInParkour then
    self._wtCancelParkour:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtCancelParkour:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:UpdateRedeployButtonVisible()
end

-- Original source @SystemSettingMainView.lua, lines 782-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:OnHideBegin]
SystemSettingMainView.OnHideBegin = function(self)
  loginfo("SystemSettingMainView:OnHideBegin")
  ULuaExtension.ReportLuaUIClose("SettingUp")
  Facade.UIManager:RemoveSubUIByParent(self, self._wtRootMain)
  PerfGearInst:ChangeFpsOp(ELowFpsType.EUI, ELowFpsOP.ELowToHigh)
  Module.SystemSetting.Config.Event.evtSystemSettingMainUIClose:Invoke()
  self:UnBindBackAction()
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    baseHud:RemoveHudOrState("GHS_EscPanel", false, false)
  else
    local hudStateManager = UE.HUDStateManager.Get(GetWorld())
    if hudStateManager then
      hudStateManager:RemoveState(UE.GameHUDSate.GHS_EscPanel, true)
    end
  end
  UClientBaseSetting:NotifyCloseSystemSetting(GetWorld())
end

-- Original source @SystemSettingMainView.lua, lines 803-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:_OnAccountBtnClicked]
SystemSettingMainView.OnAccountBtnClicked = function(self)
  if IsBuildRegionGlobal() then
    Module.Login:ShowINTLPanel(Module.Login.Config.EINTLPanelType.AccountCenter)
  elseif IsBuildRegionGA() then
    Module.AccountBind:ShowMainPanel()
  end
end

-- Original source @SystemSettingMainView.lua, lines 817-819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:OnClientRedeployStateChanged]
SystemSettingMainView.OnClientRedeployStateChanged = function(self, InRedeployState)
  self:UpdateRedeployButtonVisible()
end

-- Original source @SystemSettingMainView.lua, lines 822-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:UpdateRedeployButtonVisible]
SystemSettingMainView.UpdateRedeployButtonVisible = function(self)
  if isvalid(self._wtKillSelf) == false then
    return
  end
  local bCanClick = self:GetRedeployBtnCanClick()
  self._wtKillSelf:SetIsEnabled(bCanClick)
end

-- Original source @SystemSettingMainView.lua, lines 832-871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingMainView][string:GetRedeployBtnCanClick]
SystemSettingMainView.GetRedeployBtnCanClick__L832_871 = function(self)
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

return SystemSettingMainView
