-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>
-- Debug sources: @BattlefieldEntryMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Battlefi_truncated = {}

-- Original source @BattlefieldEntryMainPanel.lua, lines 56-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:Ctor].<upvalue:(*no name)>
Battlefi_truncated.Ctor = function(self)
  loginfo("BattlefieldEntryMainPanel:Ctor")
  self._wtLobbyTopBar = self:Wnd("WBP_Common_LobbyTopBar", LobbyTopBar)
  self._wtLobbyBottomBar = self:Wnd("WBP_Common_LobbyBottomBar", LobbyBottomBar)
  if IsHD() then
    local mobileStartBtn = self:Wnd("wtPrepareRegion", UIWidgetBase)
    if mobileStartBtn then
      mobileStartBtn:Collapsed()
    end
    self._wtPrepareRegion = self:Wnd("WBP_Hall_StartPC", HallPrepareRegionHD)
    self._wtPrepareRegion:SelfHitTestInvisible()
  else
    self._wtPrepareRegion = self:Wnd("wtPrepareRegion", HallPrepareRegion)
  end
  self._wtPrepareRegion:SetPrepareLogic(PrepareLogic)
  self._wtPrepareRegion:SetMpOrSOL(true)
  self._wtBattleMainPanel = self:Wnd("wtBattleMainPanel", UIWidgetBase)
  self._wtNameModelPanel = self:Wnd("NameModelPanel", UIWidgetBase)
  self._wtBannerBox = self:Wnd("wtBannerBox", UIWidgetBase)
  self._wtBannerPanel = self:Wnd("wtBannerPanel", LobbyBannerView)
  self._wtActivityPanelBox = self:Wnd("wtActivityPanelBox", UIWidgetBase)
  self._wtActivityPanel = self:Wnd("wtActivityPanel", ActivityMainPage)
  if self._wtActivityPanelBox then
    if IsHD() then
      self._wtActivityPanelBox:SelfHitTestInvisible()
    else
      loginfo("[ModuleDailyTask] MP IsInReview")
      self._wtActivityPanelBox:Collapsed()
    end
  end
  self._wtChatHistory = self:Wnd("WBP_SafeRoomChatHistory", UIWidgetBase)
  if IsHD() then
    self._navMgr = NavigationAgent.Create(self)
  else
    if self._wtChatHistory then
      self._wtChatHistory:Collapsed()
    end
    if self._wtLobbyTopBar then
      self._wtLobbyTopBar:Collapsed()
    end
    if self._wtLobbyBottomBar then
      self._wtLobbyBottomBar:Collapsed()
    end
  end
  self._masterTabHandle = nil
  self._collectionTabHandle = nil
  self._equipTabHandle = nil
  self._vehicleTabHandle = nil
  self._counterHandle = nil
  self._tabHandle = nil
  self._cameraMovedDoneDelegate = nil
  if DFHD_LUA == 1 then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultPrimary | Module.CommonBar.Config.ETopBarStyleFlag.Cybercafe)
  else
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  end
  Module.CommonBar:RegStackUITopBarTitle(self, "")
  if IsHD() then
    self.modelPositionOffset = {
      {
        X = 0,
        Y = 0,
        Z = 90
      },
      {
        X = 0,
        Y = 0,
        Z = 90
      },
      {
        X = 0,
        Y = 0,
        Z = 90
      },
      {
        X = 0,
        Y = 0,
        Z = 90
      }
    }
  else
    self.modelPositionOffset = {
      {
        X = 0,
        Y = 0,
        Z = 10
      },
      {
        X = 0,
        Y = 0,
        Z = 10
      },
      {
        X = 0,
        Y = 0,
        Z = 10
      },
      {
        X = 0,
        Y = 0,
        Z = 10
      }
    }
  end
  if IsConsole() then
    self.modelPositionOffset = {
      {
        X = 0,
        Y = 0,
        Z = 90
      },
      {
        X = 0,
        Y = 0,
        Z = 90
      },
      {
        X = 0,
        Y = 0,
        Z = 10
      },
      {
        X = 0,
        Y = 0,
        Z = 90
      }
    }
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 212-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_RegBottomBarTab].<upvalue:(*no name)>
Battlefi_truncated.RegBottomBarTab = function(self)
  local tabTxtList = {}
  local tabTxtEnList = {}
  local lockDataList = {}
  local reddotTrieRegItemList = {}
  for index, tabInfo in ipairs(Config.MobileMainPanelTabInfo) do
    local lockData = {
      firstLockID = tabInfo.firstLockID,
      secondLockID = tabInfo.secondLockID,
      uiNavID = tabInfo.openUIID,
      fFailedCallback = tabInfo.openFaildFunc,
      failedCallbackCaller = nil,
      fCustomLockChecker = tabInfo.customCheckFunc,
      customLockCheckerCaller = nil
    }
    table.insert(tabTxtList, tabInfo.name)
    table.insert(tabTxtEnList, tabInfo.enName)
    table.insert(lockDataList, lockData)
    table.insert(reddotTrieRegItemList, tabInfo.reddotTrieTabRegItem or {})
  end
  local topTabGroupRegInfo = {
    tabTxtList = tabTxtList,
    tabTxtEnList = tabTxtEnList,
    fCallbackIns = CreateCallBack(self._OnMainTabClicked, self),
    defalutIdx = 1,
    bTriggerCallback = true,
    bNewReddotTrie = true,
    reddotTrieRegItemList = reddotTrieRegItemList,
    lockDataList = lockDataList
  }
  Module.CommonBar:RegStackUIBottomBarTabGroupRegInfo(self, topTabGroupRegInfo)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 248-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnMainTabClicked].<upvalue:(*no name)>
Battlefi_truncated.OnMainTabClicked = function(self, curActiveIndex, lastActiveIndex)
  local tabInfo = Config.MobileMainPanelTabInfo[curActiveIndex]
  if tabInfo and tabInfo.openFunc then
    tabInfo.openFunc()
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 255-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnOpen].<upvalue:(*no name)>
Battlefi_truncated.OnOpen = function(self)
  LiteDownloadManager:SetMountGameMode(EMountGameMode.MP)
  loginfo("[xxww] BattlefieldEntryMainPanel:OnOpen")
  self:_CheckShowModule()
  self:_CheckModuleSwitcher()
  if not IsHD() then
    self._wtRankEntranceBox = self:Wnd("PlatformPaddingBox_1", UIWidgetBase)
    self._wtRankEntrance = self:Wnd("WBP_Hall_Season", UIWidgetBase)
    self._wtRankEntranceBox:SelfHitTestInvisible()
    self._wtRankEntrance:InitRankEntrance(Module.Ranking.Config.RankModeType.Tournament)
  end
  self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self._OnJoinTeam, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self._OnLeaveTeam, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamInfosUpdated, self._OnTeamMemberChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self._OnTeammateJoined, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self._OnTeammateLeft, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self._OnCaptialChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateEquipChange, self._OnTeamMemberEquipChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateStateChanged, self._OnTeamMemberStateChanged, self)
  self:AddLuaEvent(Module.Hero.Config.Events.evtSelectHeroIdForShowChanged, self._OnHeroSelectedChanged, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtStartMatching, self._OnStartMatching, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtPrepareJoinMatch, self._OnPrepareJoinMatch, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtStopPreShowLoadingView, self._OnStopPreShowLoadingView, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self._UpdateDailyTask, self)
  self:AddLuaEvent(Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated, self._ShowModuleNtf, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtAccountLevelUpdate, self._OnAccountLevelUp, self)
  self:AddLuaEvent(Server.ActivityServer.Events.evtActivityInfoUpdate, self._OnMainPageLoad, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnTmpRelayConnected, self._OnReconnectLoginOperate, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtLayerBinaryKeyReset, self._OnLayerBinaryKeyReset, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtOnLobbyBannerDataLoaded, self._OnLobbyBannerDataLoaded, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtOnLobbyEntranceDataLoaded, self._OnLobbyEntranceDataLoaded, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtOnCultureChanged, self._OnCultureChanged, self)
  self:AddLuaEvent(Server.RecruitServer.Events.evtOnRecruitmentEnded, self._RecruitEnded, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
  if Module.BattlefieldEntry.Config.bUseOld == 0 then
    Module.BattlefieldEntry.Config.bUseOldMPLobby = 0
  else
    Module.BattlefieldEntry.Config.bUseOldMPLobby = 1
  end
  self:AddLuaEvent(LuaGlobalEvents.evtLobbySceneLoaded, self._OnRefreshModel, self)
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtStartCameraMove, self._OnStartCameraMove, self)
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtEndCharacterAnimPlayEnd, self._OnCharacterAnimPlayEnd, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self._OnMainRoleLeft, self)
  self:AddLuaEvent(Module.FacePop.Config.evtFacePopClosed, self._OnFacePopClosed, self)
  self:AddLuaEvent(Module.FacePop.Config.evtFacePopJumped, self._OnFacePopJumped, self)
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Add(self._OnNotifyResolutionResized, self)
  self:AddLuaEvent(Module.Moss.Config.evtMossPanelOnShow, self._OnMossPanelOnShow, self)
  self:AddLuaEvent(Module.Moss.Config.evtMossPanelOnHide, self._OnMossPanelOnHide, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtMPPresetFetchInited, self._OnReconnected, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtHeroCardReddotsChanged, self._OnReconnected, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtMPEquipedItemsChanged, self._OnReconnected, self)
  self:AddLuaEvent(Server.SettlementServer.Events.evtInventoryCollectionFetchFinished, self._OnRefreshCharacter, self)
  self:AddLuaEvent(LuaGlobalEvents.evtStageChangeEnter, self.OnSubstageEnter, self)
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
  if ctrl then
    if self.ScreenMaterialLoadedHandle then
      if ctrl.OnScreenMaterialLoadComplete then
        ctrl.OnScreenMaterialLoadComplete:Remove(self.ScreenMaterialLoadedHandle)
      end
      self.ScreenMaterialLoadedHandle = nil
    end
    if ctrl.OnScreenMaterialLoadComplete then
      self.ScreenMaterialLoadedHandle = ctrl.OnScreenMaterialLoadComplete:Add(self.OnScreenMaterialLoadedComplete, self)
    end
  end
  Module.LobbyDisplay:SetWearSuit(true)
  if Module.BattlefieldEntry.JumpParam then
    Timer.DelayCall(2, function()
      Module.GameMode:JumpToSubMode(Module.BattlefieldEntry.JumpParam)
      Module.BattlefieldEntry.JumpParam = nil
    end)
  end
  if Module.Jump:HasJumpSingleInWait() then
    Timer.DelayCall(2, function()
      Module.Jump:TriggerJumpModeSuccess()
    end)
  end
  if Server.AccountServer:IsInRoom() then
    logwarning("BattlefieldEntryMainPanel:OnOpen GotoRoom")
    Module.Room:GoBackRoom()
  end
  Module.Guide:SendGuideSpecLog(Module.Guide.Config.ESpecCommonEventLogId.OpenMpMainPanel, true)
  if IsHD() then
    self:_InitShortcuts()
  end
  Server.ActivityServer:ResetActLastTriggerTime()
  Server.ActivityServer:InitActivityInfo()
  LiteDownloadManager:ResetAllDownloadedQuestIDs()
  self._wtBannerBox:Collapsed()
  Server.ModuleUnlockServer:ReqGetLobbyBannerData(CreateCallBack(self._OnLobbyBannerDataLoaded, self))
  if not IsHD() then
    Server.ModuleUnlockServer:ReqGetLobbyEntranceData(CreateCallBack(self._OnLobbyEntranceDataLoaded, self))
  end
  self:CheckLiteWifiDownload()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 427-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_osDeferOrigScreenMaterialFn]
Battlefi_truncated.osDeferOrigScreenMaterialFn = function(self)
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  logerror("BattlefieldEntryMainPanel:OnScreenMaterialLoadedComplete", curSubStage)
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "ResetSceneTexture")
  Module.LobbyDisplay:PlayHallVedio()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 435-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:CheckLiteWifiDownload]
Battlefi_truncated.CheckLiteWifiDownload = function(self)
  if not Module.Guide:IsNewPlayerGuideFinished() then
    loginfo("BattlefieldEntryMainPanel:OnShow new player guide has not  finished, skip lite package check logics")
    if Module.ExpansionPackCoordinator:IsSupportLitePackage() then
      Module.ExpansionPackCoordinator:CheckIfAutoDownloadPacks(2)
    end
    return
  end
  if IsMobile() then
    LiteDownloadManager:CheckMPModuleMapState()
  end
  if Module.ExpansionPackCoordinator:IsMobileOrMobileEditor() then
    if LiteDownloadManager:IsSupportLitePackage() then
      local keyToPop = "FirstPopDownloadWindowForCNHDResSHE4"
      local keyToCheckDownload = "UserNeedCheckAndDownloadHDSHE4"
      local bBeginDonloadHD = false
      self.HDResModuleName = "HDRuntimeCollection"
      local deviceLevel = PerfGearPipelineInst:GetDeviceLevel()
      local freeSpace = LiteDownloadManager:GetDeviceFreeSpace()
      local HD_LiteDownloadGBNum = 1073741824
      local spaceGB = freeSpace / HD_LiteDownloadGBNum
      loginfo("[BattlefieldEntryMainPanel] OnShow spaceGB:" .. tostring(spaceGB))
      if IsBuildRegionCN() then
        loginfo("[BattlefieldEntryMainPanel] OnShow IsBuildRegionCN deviceLevel:" .. tostring(deviceLevel))
        local bNeedHD = Facade.ConfigManager:GetBoolean("LITE_NEED_UPDATE_HD_FLAG", false)
        local HDState = LiteDownloadManager:IsHDDownloadStatus()
        if 0 < deviceLevel and deviceLevel <= HD_WIFI_DOWNLOAD_MODEL_LEVEL_CN and bNeedHD == false and HDState == false then
          loginfo("[BattlefieldEntryMainPanel] OnShow CN check BeforeLoginHD")
          local bAlreadyPopDownloadWindow = Facade.ConfigManager:GetUserBoolean(keyToPop, false)
          if not bAlreadyPopDownloadWindow then
            local function fConfirm()
              if 3 < spaceGB then
                bBeginDonloadHD = true
                
                LiteDownloadManager:DownloadByModuleName(self.HDResModuleName)
              end
              Facade.ConfigManager:SetUserBoolean(keyToPop, true)
              Facade.ConfigManager:SetUserBoolean(keyToCheckDownload, true)
              LogAnalysisTool.SignButtonClicked(ButtonIdEnum.LitePOPToTipsDownloadHDOK)
            end
            
            local function fCancel()
              Facade.ConfigManager:SetUserBoolean(keyToPop, true)
              Facade.ConfigManager:SetUserBoolean(keyToCheckDownload, false)
              LogAnalysisTool.SignButtonClicked(ButtonIdEnum.LitePOPToTipsDownloadHDCancel)
            end
            
            Module.CommonTips:ShowConfirmWindow(Module.LitePackage.Config.Loc.POPWINDOW_FOR_DOWNLOAD_HDRES_CN, fCancel, fConfirm, Module.SystemSetting.Config.Loc.confirmBtnText, Module.SystemSetting.Config.Loc.cancelBtnText)
          end
        end
      end
      if IsBuildRegionGlobal() then
        loginfo("[BattlefieldEntryMainPanel] OnShow IsBuildRegionGlobal deviceLevel:" .. tostring(deviceLevel))
        if deviceLevel > HD_WIFI_DOWNLOAD_MODEL_LEVEL_GLOBAL and 5 < spaceGB then
          loginfo("[BattlefieldEntryMainPanel] OnShow Global check BeforeLoginHD")
          local bAlreadyPopDownloadWindow = Facade.ConfigManager:GetUserBoolean(keyToPop, false)
          if not bAlreadyPopDownloadWindow then
            local function fConfirm()
              if 3 < spaceGB then
                bBeginDonloadHD = true
                
                LiteDownloadManager:DownloadByModuleName(self.HDResModuleName)
              end
              Facade.ConfigManager:SetUserBoolean(keyToPop, true)
              Facade.ConfigManager:SetUserBoolean(keyToCheckDownload, true)
              LogAnalysisTool.SignButtonClicked(ButtonIdEnum.LitePOPToTipsDownloadHDOK)
            end
            
            local function fCancel()
              Facade.ConfigManager:SetUserBoolean(keyToPop, true)
              Facade.ConfigManager:SetUserBoolean(keyToCheckDownload, false)
              LogAnalysisTool.SignButtonClicked(ButtonIdEnum.LitePOPToTipsDownloadHDCancel)
            end
            
            Module.CommonTips:ShowConfirmWindow(Module.LitePackage.Config.Loc.POPWINDOW_FOR_DOWNLOAD_HDRES_CN, fConfirm, fCancel)
          end
        end
      end
      if IsBuildRegionCN() or IsBuildRegionGlobal() then
        local bUserNeedCheckAndDownloadHD = Facade.ConfigManager:GetUserBoolean(keyToCheckDownload, false)
        if bUserNeedCheckAndDownloadHD then
          local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(self.HDResModuleName)
          if bDownloaded == false and 3 < spaceGB then
            bBeginDonloadHD = true
            LiteDownloadManager:DownloadByModuleName(self.HDResModuleName)
          end
        end
      end
      if bBeginDonloadHD == false then
        LiteDownloadManager:CheckWIFIDownloadQuests(2)
      end
    end
  elseif Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    Module.ExpansionPackCoordinator:CheckIfAutoDownloadPacks(2)
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 580-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_UpdateDailyTask]
Battlefi_truncated.UpdateDailyTask = function(self, moduleId, isUnlock)
  if moduleId == SwitchModuleID.ModuleDailyTaskMP then
    loginfo("[ModuleDailyTask] MP Update")
  end
  Server.ModuleUnlockServer:ReqGetLobbyBannerData()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 596-636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_ToggleBarSwitchMode]
Battlefi_truncated.ToggleBarSwitchMode = function(self)
  if Module.Moss:GetMossIsShowed() then
    Module.Moss:HideMoss()
    return
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIBack)
  Module.CommonBar:ShowBarSwitchMode()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbySwitchToSOL)
  else
    LogAnalysisTool.SignButtonClicked(10120010)
  end
  if IsHD() and WidgetUtil.IsGamepad() then
    local UDFMGameHudDelegates = import("DFMGameHudDelegates")
    logwarning("BattlefieldEntryMainPanel:_ToggleBarSwitchMode(), Simulated pressing down")
    Module.GVoice:OnButtonMicrophonePress_PC_CPP(true)
    
    local function fOnKeyUp(inKeyEvent)
      local UKismetInputLibrary = import("KismetInputLibrary")
      local key = UKismetInputLibrary.GetKey(inKeyEvent)
      if key.KeyName == "Gamepad_Special_Left" then
        logwarning("BattlefieldEntryMainPanel:_ToggleBarSwitchMode(), Simulated releasing")
        Module.GVoice:OnButtonMicrophonePress_PC_CPP(false)
        if self._OnKeyUpEventHandle then
          UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleKeyUpEvent:Remove(self._OnKeyUpEventHandle)
          self._OnKeyUpEventHandle = nil
        end
      end
    end
    
    self._OnKeyUpEventHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleKeyUpEvent:Add(fOnKeyUp)
  end
  logerror("[BattleField] mp click esc")
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 638-648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_ToggleSettingEntrance]
Battlefi_truncated.ToggleSettingEntrance = function(self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIBack)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbySetting)
  else
    LogAnalysisTool.SignButtonClicked(10120010)
  end
  logerror("[BattleField] mp click esc")
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 656-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnClose].<upvalue:(*no name)>
Battlefi_truncated.OnClose = function(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  Module.ExpansionPackCoordinator:PauseAll()
  loginfo("BattlefieldEntryMainPanel:OnClose")
  self:RemoveAllLuaEvent()
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Remove(self._OnNotifyResolutionResized, self)
  local cameraMovedDoneDelegate = Facade.HallSceneManager:TryGetSceneCameraMovedDone(ESubStage.MainFlowLobby)
  if cameraMovedDoneDelegate ~= nil then
    cameraMovedDoneDelegate:Remove(self._OnEndCameraMove, self)
    logwarning("[darc] 取消监听HallCameraMovedDone")
  end
  self._cameraMovedDoneDelegate = nil
  if self._tabHandle then
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 680-777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnActivate]
Battlefi_truncated.OnActivate = function(self)
  loginfo("[v_dzhanshen] BattlefieldEntryMainPanel:OnActivate")
  self:_CheckShowModule()
  self:_CheckModuleSwitcher()
  self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self._OnJoinTeam, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self._OnLeaveTeam, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamInfosUpdated, self._OnTeamMemberChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self._OnTeammateJoined, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self._OnTeammateLeft, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self._OnCaptialChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateEquipChange, self._OnTeamMemberEquipChanged, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateStateChanged, self._OnTeamMemberStateChanged, self)
  self:AddLuaEvent(Module.Hero.Config.Events.evtSelectHeroIdForShowChanged, self._OnHeroSelectedChanged, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtStartMatching, self._OnStartMatching, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtPrepareJoinMatch, self._OnPrepareJoinMatch, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtStopPreShowLoadingView, self._OnStopPreShowLoadingView, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self._UpdateDailyTask, self)
  self:AddLuaEvent(Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated, self._ShowModuleNtf, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtAccountLevelUpdate, self._OnAccountLevelUp, self)
  self:AddLuaEvent(Server.ActivityServer.Events.evtActivityInfoUpdate, self._OnMainPageLoad, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnTmpRelayConnected, self._OnReconnectLoginOperate, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtLayerBinaryKeyReset, self._OnLayerBinaryKeyReset, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtOnLobbyBannerDataLoaded, self._OnLobbyBannerDataLoaded, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtOnLobbyEntranceDataLoaded, self._OnLobbyEntranceDataLoaded, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtOnCultureChanged, self._OnCultureChanged, self)
  self:AddLuaEvent(Server.RecruitServer.Events.evtOnRecruitmentEnded, self._RecruitEnded, self)
  if Module.BattlefieldEntry.Config.bUseOld == 0 then
    Module.BattlefieldEntry.Config.bUseOldMPLobby = 0
  else
    Module.BattlefieldEntry.Config.bUseOldMPLobby = 1
  end
  self:AddLuaEvent(LuaGlobalEvents.evtLobbySceneLoaded, self._OnRefreshModel, self)
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtStartCameraMove, self._OnStartCameraMove, self)
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtEndCharacterAnimPlayEnd, self._OnCharacterAnimPlayEnd, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self._OnMainRoleLeft, self)
  self:AddLuaEvent(Module.FacePop.Config.evtFacePopClosed, self._OnFacePopClosed, self)
  self:AddLuaEvent(Module.FacePop.Config.evtFacePopJumped, self._OnFacePopJumped, self)
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Add(self._OnNotifyResolutionResized, self)
  self:AddLuaEvent(Module.Moss.Config.evtMossPanelOnShow, self._OnMossPanelOnShow, self)
  self:AddLuaEvent(Module.Moss.Config.evtMossPanelOnHide, self._OnMossPanelOnHide, self)
  self:AddLuaEvent(Server.SettlementServer.Events.evtInventoryCollectionFetchFinished, self._OnRefreshCharacter, self)
  Module.LobbyDisplay:SetWearSuit(true)
  if Module.BattlefieldEntry.JumpParam then
    Timer.DelayCall(2, function()
      Module.GameMode:JumpToSubMode(Module.BattlefieldEntry.JumpParam)
      Module.BattlefieldEntry.JumpParam = nil
    end)
  end
  if Module.Jump:HasJumpSingleInWait() then
    Timer.DelayCall(2, function()
      Module.Jump:TriggerJumpModeSuccess()
    end)
  end
  if LiteDownloadManager:IsSupportLitePackage() then
    LiteDownloadManager:StartCheckModuleInfosAsync()
  else
  end
  if Server.AccountServer:IsInRoom() then
    logwarning("BattlefieldEntryMainPanel:OnOpen GotoRoom")
    Module.Room:GoBackRoom()
  end
  Module.Guide:SendGuideSpecLog(Module.Guide.Config.ESpecCommonEventLogId.OpenMpMainPanel, true)
  if IsHD() then
    self:_InitShortcuts()
  end
  Server.ActivityServer:InitActivityInfo()
  LiteDownloadManager:ResetAllDownloadedQuestIDs()
  self._wtBannerBox:Collapsed()
  Server.ModuleUnlockServer:ReqGetLobbyBannerData(CreateCallBack(self._OnLobbyBannerDataLoaded, self))
  if not IsHD() then
    Server.ModuleUnlockServer:ReqGetLobbyEntranceData(CreateCallBack(self._OnLobbyEntranceDataLoaded, self))
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 779-795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnDeactivate]
Battlefi_truncated.OnDeactivate = function(self)
  loginfo("[v_dzhanshen] BattlefieldEntryMainPanel:OnDeactivate")
  self:RemoveAllLuaEvent()
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Remove(self._OnNotifyResolutionResized, self)
  local cameraMovedDoneDelegate = Facade.HallSceneManager:TryGetSceneCameraMovedDone(ESubStage.MainFlowLobby)
  if cameraMovedDoneDelegate ~= nil then
    cameraMovedDoneDelegate:Remove(self._OnEndCameraMove, self)
    logwarning("[darc] 取消监听HallCameraMovedDone")
  end
  self._cameraMovedDoneDelegate = nil
  self._masterTabHandle = nil
  self._collectionTabHandle = nil
  self._equipTabHandle = nil
  self._vehicleTabHandle = nil
  self._tabHandle = nil
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 797-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnReconnectLoginOperate]
Battlefi_truncated.OnReconnectLoginOperate = function(self)
  Server.FriendServer:FetchApplyPlayerList()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 803-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnShow].<upvalue:(*no name)>
Battlefi_truncated.OnShow = function(self)
  if Facade.UIManager:GetIsJumpRollbackTransition() then
    Facade.UIManager:CommitTransition(false)
    Facade.UIManager:SetIsJumpRollbackTransition(false)
  end
  if not IsHD() then
    self:AddLuaEvent(Server.FrontEndChatServer.Events.evtShowAnnouncement, self.ShowAnnouncement, self)
  end
  if DFMGameNotch:IsFoldDevice() and not self.statusHandle then
    self.statusHandle = DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self.OnFoldStatusChanged, self))
  end
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
  if ctrl then
    if self.ScreenMaterialLoadedHandle then
      if ctrl.OnScreenMaterialLoadComplete then
        ctrl.OnScreenMaterialLoadComplete:Remove(self.ScreenMaterialLoadedHandle)
      end
      self.ScreenMaterialLoadedHandle = nil
    end
    if ctrl.OnScreenMaterialLoadComplete then
      self.ScreenMaterialLoadedHandle = ctrl.OnScreenMaterialLoadComplete:Add(self.OnScreenMaterialLoadedComplete, self)
    end
  end
  Module.BattlefieldEntry.Config.evtMainPanelOpen:Invoke()
  loginfo("BattlefieldEntryMainPanel:OnShow")
  self._startMoveCamera = false
  self:_InitNameModelItems()
  Module.LobbyDisplay:EnterLobbyDisplayPerfGear()
  UDFMTODSubSystem.Get():SetSequenceManagerRunningStatus(false)
  Server.FrontEndChatServer:SetChatInLobby(true)
  self:ShowAnnouncement()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 842-882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnHide]
Battlefi_truncated.OnHide = function(self)
  Server.FrontEndChatServer:SetChatInLobby(false)
  Server.FrontEndChatServer.Events.evtHideAnnouncement:Invoke()
  Server.MossServer.Events.evtHideMoss:Invoke()
  if not IsHD() then
    self:RemoveLuaEvent(Server.FrontEndChatServer.Events.evtShowAnnouncement)
  end
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
  if ctrl then
    if self.activeHandle then
      ctrl.OnWindowActive:Remove(self.activeHandle)
      self.activeHandle = nil
    end
    if self.loadedHandle then
      ctrl.OnAnimSeqLoaded:Remove(self.loadedHandle)
      self.loadedHandle = nil
    end
    if self.ScreenMaterialLoadedHandle then
      if ctrl.OnScreenMaterialLoadComplete then
        ctrl.OnScreenMaterialLoadComplete:Remove(self.ScreenMaterialLoadedHandle)
      end
      self.ScreenMaterialLoadedHandle = nil
    end
  end
  if DFMGameNotch:IsFoldDevice() and self.statusHandle then
    loginfo("BattlefieldEntryMainPanel:remove fold status")
    DFMGameNotch.OnFoldStatusChanged:Remove(self.statusHandle)
    self.statusHandle = nil
  end
  loginfo("BattlefieldEntryMainPanel:OnHide")
  Module.BattlefieldEntry.Config.evtMainPanelHide:Invoke()
  if self._announcementTimer then
    self._announcementTimer:Release()
    self._announcementTimer = nil
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 884-924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnShowBegin]
Battlefi_truncated.OnShowBegin = function(self)
  logwarning("BattlefieldEntryMainPanel:OnShowBegin")
  if IsHD() then
    Server.MossServer.Events.evtShowMoss:Invoke()
  end
  Module.BattlefieldEntry.Config.evtMainPanelShowBegin:Invoke()
  Module.BattlefieldEntry.Field._bOpeningMainPanelByGameFlowChange = false
  if DFHD_LUA == 1 then
    self._MainTabInputSummaryV2 = {}
    self._MainTabInputSummaryV2_SideBar = {}
    self:_InitMainTabInputSummaryV2(self._MainTabInputSummaryV2)
    self:_InitMainTabInputSummaryV2(self._MainTabInputSummaryV2_SideBar, true)
    self:_OnRegRoomHD(self._MainTabInputSummaryV2)
    self:_OnRegRoomHD(self._MainTabInputSummaryV2_SideBar)
    self:_EnableGamepadFeature(true)
    Module.CommonBar:RegStackUINavInputSummary(self, {
      {
        actionName = "SwitchLobbyMode",
        func = self._ToggleBarSwitchMode,
        caller = self
      }
    })
  else
    Module.CommonBar:BindPersistentBackHandler(self._OnQuitBtnClick, self)
    Module.CommonBar:RegStackUIBeforeBackConfirm(self, Module.SystemSetting.Config.Loc.ConfirmQuitLogin)
    self:_RegBottomBarTab()
    if self._wtLobbyBottomBar then
      self._wtLobbyBottomBar:UpdateBarByCurStackUI(self)
    end
  end
  Module.CommonBar:RegStackUITopBarCurrencyTypeList(self, {
    ECurrencyClientId.Diamond
  })
  Module.CommonBar:RegStackUITopBarNetSignal(self, true)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 926-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:ShowAnnouncement]
Battlefi_truncated.ShowAnnouncement = function(self)
  if self._bHideAnnouncement then
    return
  end
  local bShow = false
  if IsHD() then
    Server.FrontEndChatServer.Events.evtShowAnnouncement:Invoke()
    return
  else
    bShow = self._wtLobbyTopBar:ShowAnnouncement()
  end
  if not bShow then
    if self._announcementTimer then
      self._announcementTimer:Release()
      self._announcementTimer = nil
    end
  elseif self._announcementTimer == nil then
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 952-983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnRegRoomHD]
Battlefi_truncated.OnRegRoomHD = function(self, MainTabInputSummaryV2)
  loginfo("自建房开启 BattlefieldEntryMainPanel:_OnRegRoomHD(MainTabInputSummaryV2)", Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemMPRoom))
  local roomIdx = -1
  for idx, v in pairs(MainTabInputSummaryV2) do
    if v.actionName == "OpenRoomSelectPanel" then
      roomIdx = idx
      break
    end
  end
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemMPRoom) ~= EFirstLockResult.Open then
    if roomIdx ~= -1 then
      table.remove(MainTabInputSummaryV2, roomIdx)
    end
  elseif roomIdx == -1 then
    table.insert(MainTabInputSummaryV2, {
      actionName = "OpenRoomSelectPanel",
      func = function()
        Module.Room:ShowSelectRoomPanel()
      end,
      iconID = "IconRoom"
    })
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 985-996.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnHideBegin]
Battlefi_truncated.OnHideBegin = function(self)
  loginfo("BattlefieldEntryMainPanel:OnHideBegin")
  if IsHD() then
    self:_EnableGamepadFeature(false)
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1036-1049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_RemoveShortcuts]
Battlefi_truncated.RemoveShortcuts = function(self)
  if self._hActionBack then
    self:RemoveInputActionBinding(self._hActionBack)
    self._hActionBack = nil
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1051-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnQuitBtnClick]
Battlefi_truncated.OnQuitBtnClick = function(self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Module.Login:BackToLogin()
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1058-1060.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnSettingBtnClick]
Battlefi_truncated.OnSettingBtnClick = function(self)
  Module.SystemSetting:ShowSystemSettingMainView()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1062-1064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnCollectionBtnClick]
Battlefi_truncated.OnCollectionBtnClick = function(self)
  Module.Collection:ShowMainPanel()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1066-1073.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnActivityBtnClick]
Battlefi_truncated.OnActivityBtnClick = function(self)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyActivity)
  else
    LogAnalysisTool.SignButtonClicked(10120030)
  end
  Module.Activity:ShowActivityPanel()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1075-1078.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnDownloadBtnClick]
Battlefi_truncated.OnDownloadBtnClick = function(self)
  Module.LitePackage:ShowMainPanel()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1083-1085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnRecruitBtnClick]
Battlefi_truncated.OnRecruitBtnClick = function(self)
  Module.Recruit:ShowMainPanel()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1087-1089.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnInviteBtnClick]
Battlefi_truncated.OnInviteBtnClick = function(self)
  Module.Social:OpenInvitePanel()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1091-1098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnMailBtnClick]
Battlefi_truncated.OnMailBtnClick = function(self)
  Module.Mail:ShowMainPanel(Module.Mail.Config.ESocialType.Mail)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyMail)
  else
    LogAnalysisTool.SignButtonClicked(10120005)
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1100-1102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnFriendBtnClick]
Battlefi_truncated.OnFriendBtnClick = function(self)
  Module.Mail:ShowFriendPanel()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1104-1111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnChatBtnClick]
Battlefi_truncated.OnChatBtnClick = function(self)
  Module.Mail:ShowMainPanel(Module.Mail.Config.ESocialType.Chat)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyChat)
  else
    LogAnalysisTool.SignButtonClicked(10120009)
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1113-1120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnStoreBtnClick]
Battlefi_truncated.OnStoreBtnClick = function(self)
  Module.Store:ShowMainPanel()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyStore)
  else
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1122-1129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnPlayerInfoBtnClick]
Battlefi_truncated.OnPlayerInfoBtnClick = function(self)
  Module.RoleInfo:ShowMainPanel()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyRoleInfo)
  else
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1131-1138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnBPBtnClick]
Battlefi_truncated.OnBPBtnClick = function(self)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyBattlePass)
  else
  end
  Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain, Module.BattlePass.Field.eBPOriginType.MP)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1140-1157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnMossPanelOnShow]
Battlefi_truncated.OnMossPanelOnShow = function(self)
  self._bHideAnnouncement = true
  if DFHD_LUA == 0 then
    if self._wtLobbyBottomBar then
      self._wtLobbyBottomBar:ShowBtnsPanel(false)
    end
    self._wtLobbyTopBar:HideAnnouncementManuel()
    if self._announcementTimer then
      self._announcementTimer:Release()
      self._announcementTimer = nil
    end
  else
    Server.FrontEndChatServer:SetCanOpenAnouncement(false)
    Server.FrontEndChatServer.Events.evtHideAnnouncement:Invoke()
    Module.Chat:OnStackUIChatStateSwitch(UIName2ID.MossMainPanel, EStackAction.Push)
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1159-1171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnMossPanelOnHide]
Battlefi_truncated.OnMossPanelOnHide = function(self)
  self._bHideAnnouncement = false
  if DFHD_LUA == 0 then
    if self._wtLobbyBottomBar then
      self._wtLobbyBottomBar:ShowBtnsPanel(true)
    end
  else
    Server.FrontEndChatServer:SetCanOpenAnouncement(true)
    Module.Chat:OnStackUIChatStateSwitch(UIName2ID.MossMainPanel, EStackAction.Pop)
  end
  self:ShowAnnouncement()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1173-1178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_RefreshMailAndFriendRedDot]
Battlefi_truncated.RefreshMailAndFriendRedDot = function(self)
  local totalNewMail = Server.MailServer:GetNewMailTotalNum()
  local applyNewFriend = Module.Friend:GetNewFriendApplyNum()
  self:_SetLabelRedDot(applyNewFriend, self._wtFriendReddot, false)
  self:_SetLabelRedDot(totalNewMail, self._wtMailReddot, false)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1180-1189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnRefreshModel]
Battlefi_truncated.OnRefreshModel = function(self, curSubStageType)
  if curSubStageType == ESubStage.MainFlowLobby and Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    Module.LobbyDisplay:SetMpScreenMaterial(ESubStage.MainFlowLobby, "Mp")
    Module.LobbyDisplay:SwitchMainFlow2()
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1191-1193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnRefreshCharacter]
Battlefi_truncated.OnRefreshCharacter = function(self)
  Module.LobbyDisplay:SetMainFlowSetCharacterInfo(EMainFlowCtrlType.MainFlowCtrl_MP, true)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1196-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_SetLabelRedDot]
Battlefi_truncated.SetLabelRedDot = function(self, num, dotWidget, showNum)
  showNum = setdefault(showNum, true)
  dotWidget:Visible()
  if not showNum then
    if num <= 0 then
      dotWidget:Hidden()
      return
    end
    dotWidget:BpSetReddotType(1)
    return
  else
    dotWidget:BpSetReddotType(3)
  end
  if num <= 0 then
    dotWidget:Hidden()
  elseif 99 <= num then
    local numTxt = dotWidget:Wnd("wReddotText", UITextBlock)
    numTxt:SetText("99")
  else
    local numTxt = dotWidget:Wnd("wReddotText", UITextBlock)
    numTxt:SetText(num)
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1224-1238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_InitNameModelItems]
Battlefi_truncated.InitNameModelItems = function(self)
  loginfo("BattlefieldEntryMainPanel:_InitNameModelItems")
  self._nameModeItems = {}
  local promiseGroup = {}
  for i = 1, 4 do
    local teamModeItem = self:Wnd(string.format("WBP_Hall_TeamModelItem_%s", tostring(i)), UIWidgetBase)
    if isvalid(teamModeItem) then
      teamModeItem:Collapsed()
      table.insert(self._nameModeItems, teamModeItem)
    end
  end
  self:_RefreshModelItems()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1246-1252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_RefreshModelItemsPosBySlot].<upvalue:WorldSpace2WidgetSpace>
Battlefi_truncated.RefreshModelItemsPosBySlot = function(worldLoc, parentWidget)
  local playerCtrl = GameplayStatics.GetPlayerController(GetWorld(), 0)
  local screenLoc = Module.LobbyDisplay.ProjectWorldToScreen(playerCtrl, worldLoc, true)
  local uiLoc = SlateBlueprintLibrary.ScreenToWidgetLocal(GetWorld(), parentWidget:GetCachedGeometry(), screenLoc, nil)
  return uiLoc
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1255-1319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_RefreshModelItems]
Battlefi_truncated.RefreshModelItems = function(self)
  loginfo("BattlefieldEntryMainPanel:_RefreshModelItems")
  if self._nameModeItems == nil then
    loginfo("BattlefieldEntryMainPanel:_RefreshModelItems aborted no ModelItems!")
    return
  end
  loginfo("BattlefieldEntryMainPanel:#_nameModeItems", #self._nameModeItems)
  for index, teamModeItem in ipairs(self._nameModeItems) do
    teamModeItem:ToggleListeners(false)
    teamModeItem:Collapsed()
  end
  local displayCtrl = Module.LobbyDisplay
  if Module.LobbyDisplay.IsInCustomTeam() then
    local members = Server.TeamServer:GetMembers()
    logwarning("BattlefieldEntryMainPanel:membersNums", table.nums(members))
    for i, member in pairs(members) do
      local index = -1
      if member.PlayerID == Server.AccountServer:GetPlayerId() then
        index = 1
      else
        index = Server.TeamServer:FindSeat(member.PlayerID)
      end
      local modelItem = self._nameModeItems[index]
      if modelItem ~= nil then
        modelItem:SetPlayerInfo(member)
        modelItem:SetIsSelf(index == 1)
        modelItem:ToggleListeners(true)
        if index == 1 then
          local state = displayCtrl:GetMainRoleAnimState()
          if displayCtrl:IsAnimStatePlayEnd(state) or not IsHD() then
            self:_RefreshModelItemsPosBySlot(1)
          end
        else
          local info = displayCtrl:GetTeammateAnimState()
          if displayCtrl:IsAnimStatePlayEnd(info[member.PlayerID]) or not IsHD() then
            self:_RefreshModelItemsPosBySlot(index)
          end
        end
      else
        loginfo("BattlefieldEntryMainPanel:_RefreshModelItems item aborted")
      end
    end
  else
  end
  self:TryAddDelegate()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1321-1359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_RefreshModelItemsPos]
Battlefi_truncated.RefreshModelItemsPos = function(self)
  if self._startMoveCamera then
    loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos _startMoveCamera = false")
    return
  end
  loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos")
  if self._nameModeItems == nil then
    loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos aborted no ModelItems!")
    return
  end
  loginfo("BattlefieldEntryMainPanel:#_nameModeItems", #self._nameModeItems)
  local displayCtrl = Module.LobbyDisplay
  if displayCtrl.IsInCustomTeam() then
    local members = Server.TeamServer:GetMembers()
    logwarning("BattlefieldEntryMainPanel:membersNums", table.nums(members))
    for i, member in pairs(members) do
      local index = -1
      if member.PlayerID == Server.AccountServer:GetPlayerId() then
        index = 1
      else
        index = Server.TeamServer:FindSeat(member.PlayerID)
      end
      if index == 1 then
        local state = displayCtrl:GetMainRoleAnimState()
        if displayCtrl:IsAnimStatePlayEnd(state) then
          self:_RefreshModelItemsPosBySlot(1)
        end
      else
        local info = displayCtrl:GetTeammateAnimState()
        if displayCtrl:IsAnimStatePlayEnd(info[member.PlayerID]) then
          self:_RefreshModelItemsPosBySlot(index)
        end
      end
    end
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1373-1378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnLeaveTeam]
Battlefi_truncated.OnLeaveTeam = function(self, myteamid, teamid, isrepeat)
  if not isrepeat then
    self:_OnMainRoleLeft()
  end
  self:_RefreshModelItems()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1380-1383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnTeamMemberChanged]
Battlefi_truncated.OnTeamMemberChanged = function(self)
  self:_OnRefreshCharacter()
  self:_RefreshModelItems()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1385-1393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnJoinTeam]
Battlefi_truncated.OnJoinTeam = function(self)
  local info = Server.TeamServer:GetMembers()
  for k, v in pairs(info) do
    if v.PlayerID ~= Server.AccountServer:GetPlayerId() then
      Module.LobbyDisplay:RefreshPlayerModelByInfo(EMainFlowCtrlType.MainFlowCtrl_MP, v)
    end
  end
  self:_RefreshModelItems()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1395-1402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnTeammateJoined]
Battlefi_truncated.OnTeammateJoined = function(self, playerId)
  local info = Server.TeamServer:GetMemberById(playerId)
  Module.LobbyDisplay:RefreshPlayerModelByInfo(EMainFlowCtrlType.MainFlowCtrl_MP, info)
  if not IsHD() then
    Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
  end
  self:_RefreshModelItems()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1404-1411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnTeammateLeft]
Battlefi_truncated.OnTeammateLeft = function(self, playerId, teammateName, teamId, slot)
  Module.LobbyDisplay:ClearPlayerModel(EMainFlowCtrlType.MainFlowCtrl_MP)
  Module.LobbyDisplay:OnTeammateLeft(playerId, teammateName, teamId, slot)
  if not IsHD() then
    Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
  end
  self:_RefreshModelItems()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1417-1428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnTeamMemberEquipChanged]
Battlefi_truncated.OnTeamMemberEquipChanged = function(self, playerInfo, addEquips, removeEquips, reModel, reName)
  Module.LobbyDisplay:RefreshTeammateByEquipChange(EMainFlowCtrlType.MainFlowCtrl_MP, playerInfo, addEquips, removeEquips, reModel)
  if reName or reModel then
    self:_RefreshModelItems()
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1439-1441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnCultureChanged]
Battlefi_truncated.OnCultureChanged = function(self)
  Server.ModuleUnlockServer:ReqGetLobbyBannerData()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1443-1445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_ShowModuleNtf]
Battlefi_truncated.ShowModuleNtf = function(self, moduleId)
  Server.ModuleUnlockServer:ReqGetLobbyBannerData()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1447-1451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnAccountLevelUp]
Battlefi_truncated.OnAccountLevelUp = function(self, accountLv, preaccountLv)
  if preaccountLv < accountLv and Server.RoleInfoServer.accountDeltaExp > 0 then
    Server.ModuleUnlockServer:ReqGetLobbyBannerData()
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1453-1458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_CheckModuleSwitcher]
Battlefi_truncated.CheckModuleSwitcher = function(self)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1460-1470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:TryAddDelegate]
Battlefi_truncated.TryAddDelegate = function(self)
  if ULuautils.IsObjValid(self._cameraMovedDoneDelegate) then
    return
  end
  local cameraMovedDoneDelegate = Facade.HallSceneManager:TryGetSceneCameraMovedDone(ESubStage.MainFlowLobby)
  if cameraMovedDoneDelegate ~= nil then
    self._cameraMovedDoneDelegate = cameraMovedDoneDelegate:Add(self._OnEndCameraMove, self)
    logwarning("[darc] 正在监听HallCameraMovedDone")
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1492-1495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnHeroSelectedChanged]
Battlefi_truncated.OnHeroSelectedChanged = function(self, _)
  self:_RefreshModelItems()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1497-1509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnStartMatching]
Battlefi_truncated.OnStartMatching = function(self)
  if DFHD_LUA ~= 1 then
    logerror("[BattlefieldEntryMainPanel] start matching")
    Facade.UIManager:AsyncShowUI(UIName2ID.CommonMatchTime)
  elseif Module.BattlefieldEntry.Field:GetMatchTipsHD() == nil then
    local function _OnTipsLoaded(uiIns)
      Module.BattlefieldEntry.Field:SetMatchTipsHD(uiIns)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.SafeHouseTipsHD, _OnTipsLoaded)
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1511-1516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnPrepareJoinMatch]
Battlefi_truncated.OnPrepareJoinMatch = function(self)
  if self._tabHandle then
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1524-1527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnNotifyResolutionResized]
Battlefi_truncated.OnNotifyResolutionResized = function(self)
  self:_RefreshModelItems()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1532-1535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnMasterTabClicked]
Battlefi_truncated.OnMasterTabClicked = function(self)
  self._masterTabHandle = Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemHeroLobby, UIName2ID.HeroMainPanel)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1537-1539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnCollectionTabClicked]
Battlefi_truncated.OnCollectionTabClicked = function(self)
  self._collectionTabHandle = Facade.UIManager:AsyncShowUI(UIName2ID.CollectionMainPanel)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1541-1543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnEquipTabClicked]
Battlefi_truncated.OnEquipTabClicked = function(self)
  self._equipTabHandle = Module.ArmedForce:ShowMainMPPanel()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1545-1547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnVehicleTabClicked]
Battlefi_truncated.OnVehicleTabClicked = function(self)
  self._vehicleTabHandle = Facade.UIManager:AsyncShowUI(UIName2ID.VehicleInspectorMainView)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1549-1551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnActivityJumpClicked]
Battlefi_truncated.OnActivityJumpClicked = function(self)
  Module.Activity:ShowActivityPanel()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1553-1555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnAnimStarted]
Battlefi_truncated.OnAnimStarted = function(self, anim)
  logwarning("BattlefieldEntryMainPanel:OnAnimStarted", anim)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1557-1575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnAnimFinished].<upvalue:origOnAnimFinished>.<upvalue:(*no name)>
Battlefi_truncated.OnAnimFinished = function(self, anim)
  logwarning("BattlefieldEntryMainPanel:OnAnimFinished", anim)
  if anim == self.WBP_Hall_Battle_Main_In then
    Module.BattlefieldEntry.Config.evtMainPanelShowAnimFinish:Invoke()
    local displayCtrl = Module.LobbyDisplay
    local state = displayCtrl:GetMainRoleAnimState()
    if displayCtrl:IsAnimStatePlayEnd(state) then
      self:_RefreshModelItemsPosBySlot(1)
    end
    local info = displayCtrl:GetTeammateAnimState()
    for playerId, state in pairs(info) do
      local slot = Server.TeamServer:FindSeat(playerId)
      if displayCtrl:IsAnimStatePlayEnd(state) then
        self:_RefreshModelItemsPosBySlot(slot)
      end
    end
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1582-1586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_GetNameModelItemByInstId]
Battlefi_truncated.GetNameModelItemByInstId = function(self, instId)
  local weakInst = Facade.UIManager:GetSubUI(self, UIName2ID.BattlefieldEntryTeamModelItem, instId)
  local uiInst = getfromweak(weakInst)
  return uiInst
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1588-1590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnLayerBinaryKeyReset].<upvalue:origLayerReset>.<upvalue:(*no name)>
Battlefi_truncated.OnLayerBinaryKeyReset = function(self)
  self:PlayWidgetAnim(self.WBP_Hall_Battle_Main_in)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1592-1606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnLobbyBannerDataLoaded]
Battlefi_truncated.OnLobbyBannerDataLoaded = function(self, lobbyBannerList)
  if not hasdestroy(self) and not self._bIsLoadingBanner then
    self._bIsLoadingBanner = true
    if lobbyBannerList and 0 < #lobbyBannerList and not hasdestroy(self._wtBannerBox) and not hasdestroy(self._wtBannerPanel) then
      self._wtBannerBox:SelfHitTestInvisible()
      self._wtBannerPanel:SetInfo(lobbyBannerList)
    elseif not hasdestroy(self._wtBannerBox) then
      self._wtBannerBox:Collapsed()
    end
    self._bIsLoadingBanner = false
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1608-1638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnLobbyEntranceDataLoaded]
Battlefi_truncated.OnLobbyEntranceDataLoaded = function(self, lobbyEntranceList)
  if not hasdestroy(self) then
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1640-1644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_RecruitEnded]
Battlefi_truncated.RecruitEnded = function(self)
  if not Module.LobbyDisplay.IsInCustomTeam() then
    self:_HideAllName()
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1646-1652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_HideAllName]
Battlefi_truncated.HideAllName = function(self)
  if self._nameModeItems then
    for index, teamModeItem in ipairs(self._nameModeItems) do
      teamModeItem:Collapsed()
    end
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1654-1657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnStartCameraMove]
Battlefi_truncated.OnStartCameraMove = function(self)
  self._startMoveCamera = true
  self:_HideAllName()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1659-1663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnEndCameraMove]
Battlefi_truncated.OnEndCameraMove = function(self)
  self._startMoveCamera = false
  self:_RefreshModelItemsPos()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1665-1667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnFacePopClosed]
Battlefi_truncated.OnFacePopClosed = function(self)
  Module.LobbyDisplay:OnFacePopClosed()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1669-1671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnFacePopJumped]
Battlefi_truncated.OnFacePopJumped = function(self)
  Module.LobbyDisplay:OnFacePopJumped()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1673-1680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnMainRoleLeft]
Battlefi_truncated.OnMainRoleLeft = function(self)
  Module.LobbyDisplay:OnMainRoleLeft()
  Module.LobbyDisplay:ClearPlayerModel(EMainFlowCtrlType.MainFlowCtrl_MP)
  if not IsHD() then
    Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
  end
  self:_RefreshModelItems()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1682-1684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnCharacterAnimPlayEnd]
Battlefi_truncated.OnCharacterAnimPlayEnd = function(self, slot)
  self:_RefreshModelItemsPosBySlot(slot)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1686-1745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_RefreshModelItemsPosBySlot]
Battlefi_truncated.RefreshModelItemsPosBySlot__L1686_1745 = function(self, index)
  if self._startMoveCamera then
    loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos  _startMoveCamera = false")
    return
  end
  loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos")
  if self._nameModeItems == nil then
    loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos aborted no ModelItems!")
    return
  end
  loginfo("BattlefieldEntryMainPanel:#_nameModeItems", #self._nameModeItems)
  if Module.LobbyDisplay.IsInCustomTeam() then
    local playerLoc = Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterLocationBySlot", index)
    local modelItem = self._nameModeItems[index]
    if modelItem ~= nil and playerLoc then
      modelItem:Visible()
      loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos", "index", index, "player loc:", playerLoc.X, playerLoc.Y, playerLoc.Z)
      local positionOffset = self.modelPositionOffset[index]
      playerLoc.X = playerLoc.X + positionOffset.X
      playerLoc.Y = playerLoc.Y + positionOffset.Y
      playerLoc.Z = playerLoc.Z + positionOffset.Z
      loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos", "index", index, "fixedLoc:", playerLoc.X, playerLoc.Y, playerLoc.Z)
      local loc = WorldSpace2WidgetSpace(playerLoc, self._wtNameModelPanel)
      if loc ~= nil then
        local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(modelItem)
        loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos", "index", index, "loc: ", loc.X, loc.Y)
        if slot then
          slot:SetPosition(loc)
        end
      end
    else
      loginfo("BattlefieldEntryMainPanel:_RefreshModelItemsPos item aborted")
    end
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1747-1756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnFoldStatusChanged]
Battlefi_truncated.OnFoldStatusChanged = function(self)
  loginfo("BattlefieldEntryMainPanel:OnFoldStatusChanged ")
  Timer.DelayCall(0.5, function()
    Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
    self:_RefreshModelItems()
  end)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1762-1765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnAnimSeqLoaded]
Battlefi_truncated.OnAnimSeqLoaded = function(self, SeqName)
  loginfo("BattlefieldEntryMainPanel:OnAnimSeqLoaded " .. SeqName)
  Module.LobbyDisplay:PlayMainFlowSeqByName(EMainFlowCtrlType.MainFlowCtrl_MP, SeqName)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1767-1777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnReconnected]
Battlefi_truncated.OnReconnected = function(self)
  loginfo("BattlefieldEntryMainPanel:_OnReconnected")
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow == EGameFlowStageType.Lobby then
    local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
    if curSubStage == ESubStage.MainFlowLobby then
      self:_OnRefreshCharacter()
    end
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1780-1865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_EnableGamepadFeature]
Battlefi_truncated.EnableGamepadFeature = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._OnNotifyInputTypeChangedHandle then
      if not self._OpenTaskPage then
        self._OpenTaskPage = self:AddInputActionBinding("OpenTaskPage", EInputEvent.IE_Pressed, self._JumpActivityPage, self, EDisplayInputActionPriority.UI_Stack)
      end
      if not self._OnPreviousPageOfCarouselHandle then
        self._OnPreviousPageOfCarouselHandle = self:AddInputActionBinding("Common_RightStickLeft_Gamepad", EInputEvent.IE_Pressed, self._OnSwitchPreviousPageOfCarousel, self, EDisplayInputActionPriority.UI_Stack)
      end
      if not self._OnNextPageOfCarouselHandle then
        self._OnNextPageOfCarouselHandle = self:AddInputActionBinding("Common_RightStickRight_Gamepad", EInputEvent.IE_Pressed, self._OnSwitchNextPageOfCarousel, self, EDisplayInputActionPriority.UI_Stack)
      end
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
    self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "HallChatEnter",
      func = self._OnChatBtnClick,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.CommonBar:SetBottomBarInputSummaryList(summaryList, false)
  else
    if self._navMgr then
      self._navMgr:RemoveAllGroups()
    end
    if self._OnNotifyInputTypeChangedHandle then
      UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
      self._OnNotifyInputTypeChangedHandle = nil
    end
    if self._OpenTaskPage then
      self:RemoveInputActionBinding(self._OpenTaskPage)
      self._OpenTaskPage = nil
    end
    if not self._OnPreviousPageOfCarouselHandle then
      self:RemoveInputActionBinding(self._OnPreviousPageOfCarouselHandle)
      self._OnPreviousPageOfCarouselHandle = nil
    end
    if not self._OnNextPageOfCarouselHandle then
      self:RemoveInputActionBinding(self._OnNextPageOfCarouselHandle)
      self._OnNextPageOfCarouselHandle = nil
    end
    Module.CommonBar:RecoverBottomBarInputSummaryList()
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1867-1878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_ShowSideBar]
Battlefi_truncated.ShowSideBar = function(self)
  if not IsHD() then
    return
  end
  Module.CommonBar:SetSideBar(self._MainTabInputSummaryV2_SideBar)
  Module.CommonBar:SetIsSideBarVisible(true)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1880-1889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_HideSideBar]
Battlefi_truncated.HideSideBar = function(self)
  if not IsHD() then
    return
  end
  Module.CommonBar:SetIsSideBarVisible(false)
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1892-1900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_JumpActivityPage]
Battlefi_truncated.JumpActivityPage = function(self)
  if not IsHD() then
    return
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1902-1944.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_HandleInputTypeChanged]
Battlefi_truncated.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType == EGPInputType.Gamepad then
    loginfo("BattlefieldEntryMainPanel:_HandleInputTypeChanged  Gamepad")
    if not hasdestroy(self._wtPrepareRegion) then
      self._wtPrepareRegion:SetNavGroup(self._navMgr)
    end
    if not hasdestroy(self._wtActivityPanel) then
      self._wtActivityPanel:SetNavGroup(self._navMgr)
    end
    if not hasdestroy(self._wtBannerPanel) then
      self._wtBannerPanel:SetNavGroup(self._navMgr)
    end
    if not hasdestroy(self._wtPlayerReturnEntrance) then
      self._wtPlayerReturnEntrance:SetNavGroup(self._navMgr)
    end
    Module.CommonBar:SetSideBar(self._MainTabInputSummaryV2_SideBar)
    Module.CommonBar:SetSideBarNavGroup(self._navMgr)
    self._navMgr:BuildGroupTree()
    self:_ShowSideBar()
    if self:IsInShowBeginState() then
      Module.CommonBar:RegStackUIInputSummaryV2(self, {})
    else
      Module.CommonBar:SetBottomBarInputSummaryListV2({})
    end
  else
    self:_HideSideBar()
    loginfo("BattlefieldEntryMainPanel:_HandleInputTypeChanged  _MainTabInputSummaryV2")
    if self:IsInShowBeginState() then
      Module.CommonBar:RegStackUIInputSummaryV2(self, self._MainTabInputSummaryV2)
    else
      Module.CommonBar:SetBottomBarInputSummaryListV2(self._MainTabInputSummaryV2)
    end
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 1946-2247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_InitMainTabInputSummaryV2].<upvalue:(*no name)>
Battlefi_truncated.InitMainTabInputSummaryV2 = function(self, mainTabInputSummariesList, bIsSideBar)
  if not IsHD() then
    return
  end
  if not bIsSideBar then
    table.insert(mainTabInputSummariesList, {
      actionName = (bIsSideBar and {
        "SideBar_OpenChat_Gamepad"
      } or {"OpenChat"})[1],
      func = function()
        if Facade.UIManager:CheckAnyBlockUIIsLoading() then
          return
        end
        if DFHD_LUA == 0 then
          LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyChat)
        else
          LogAnalysisTool.SignButtonClicked(10120009)
        end
        Module.Mail:ShowMainPanel(Module.Mail.Config.ESocialType.Chat)
      end,
      iconID = "IconChat",
      reddot = {
        {
          obType = EReddotTrieObserverType.Chat,
          key = "ChatUnreadMessage",
          reddotStyle = {
            reddotType = EReddotType.Normal
          }
        }
      }
    })
  end
  table.insert(mainTabInputSummariesList, {
    actionName = "OpenCollection",
    func = function()
      if Facade.UIManager:CheckAnyBlockUIIsLoading() then
        return
      end
      if DFHD_LUA == 0 then
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyCollection)
      else
        LogAnalysisTool.SignButtonClicked(10120004)
      end
      Module.Collection:ShowMainPanel()
    end,
    iconID = "IconCollection",
    reddot = {
      {
        obType = EReddotTrieObserverType.Collection,
        key = "CollectionUnlock",
        reddotStyle = {
          reddotType = EReddotType.Normal
        }
      }
    },
    lockData = {
      firstLockID = SwitchSystemID.SwitchSystemCollection
    }
  })
  table.insert(mainTabInputSummariesList, {
    actionName = "OpenMarket",
    func = function()
      if Facade.UIManager:CheckAnyBlockUIIsLoading() then
        return
      end
      if DFHD_LUA == 0 then
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyMarket)
      else
        LogAnalysisTool.SignButtonClicked(10120022)
      end
      Module.Market:ShowMainPanel()
    end,
    iconID = "IconMarket",
    lockData = {
      firstLockID = SwitchSystemID.SwitchSystemMarket,
      secondLockID = SwitchModuleID.ModuleMarket
    }
  })
  table.insert(mainTabInputSummariesList, {
    actionName = "OpenStore",
    func = function()
      if Facade.UIManager:CheckAnyBlockUIIsLoading() then
        return
      end
      if DFHD_LUA == 0 then
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyStore)
      else
        LogAnalysisTool.SignButtonClicked(10120029)
      end
      Module.Store:ShowMainPanel()
    end,
    iconID = "IconStore",
    lockData = {
      firstLockID = SwitchSystemID.SwitchSyetemStore,
      secondLockID = SwitchModuleID.ModuleShop
    },
    reddot = {
      {
        obType = EReddotTrieObserverType.Store,
        key = "",
        reddotStyle = {
          reddotType = EReddotType.Normal
        }
      }
    }
  })
  table.insert(mainTabInputSummariesList, {
    actionName = "OpenBattlePass",
    func = function()
      if Facade.UIManager:CheckAnyBlockUIIsLoading() then
        return
      end
      if DFHD_LUA == 0 then
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyBattlePass)
      else
        LogAnalysisTool.SignButtonClicked(10120028)
      end
      Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain, Module.BattlePass.Field.eBPOriginType.MP)
    end,
    iconID = "IconBattlePass",
    lockData = {
      firstLockID = SwitchSystemID.SwitchSyetemBattlePass,
      secondLockID = SwitchModuleID.ModuleBattlePass
    },
    reddot = {
      {
        obType = EReddotTrieObserverType.BattlePass,
        key = "",
        reddotStyle = {
          reddotType = EReddotType.Normal
        }
      }
    }
  })
  local activityRedDotKey
  if Module.Activity.Field:IsFilterByModeOn() then
    activityRedDotKey = ActivityRedDotLogic.KeyForMode(EArmedForceMode.MP)
  else
    activityRedDotKey = ActivityRedDotLogic.KeyForRoot()
  end
  table.insert(mainTabInputSummariesList, {
    actionName = "OpenActivity",
    func = function()
      if Facade.UIManager:CheckAnyBlockUIIsLoading() then
        return
      end
      if DFHD_LUA == 0 then
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyActivity)
      else
        LogAnalysisTool.SignButtonClicked(10120030)
      end
      Module.Activity:ShowActivityPanel()
    end,
    iconID = "IconActivity",
    reddot = {
      {
        obType = EReddotTrieObserverType.Activity,
        key = activityRedDotKey,
        reddotStyle = {
          reddotType = EReddotType.Normal
        }
      }
    },
    lockData = {
      firstLockID = SwitchSystemID.SwitchSyetemActivity
    }
  })
  if bIsSideBar then
    table.insert(mainTabInputSummariesList, {
      actionName = "MainMenu_OpenRankingList",
      func = function()
        Module.RankingList:ShowRankListMainPanel()
      end,
      iconID = "IconRanking",
      reddot = {
        {
          obType = EReddotTrieObserverType.RankingList,
          key = "",
          reddotStyle = {
            reddotType = EReddotType.Normal
          }
        }
      },
      lockData = {
        firstLockID = SwitchSystemID.SwitchSystemRankingList
      }
    })
    table.insert(mainTabInputSummariesList, {
      actionName = "MainMenu_OpenRecruit",
      func = function()
        if rawget(Server, "ArmedForceServer") then
          if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
            LogAnalysisTool.SignButtonClicked(10120031)
          else
            LogAnalysisTool.SignButtonClicked(10030031)
          end
        end
        Module.Recruit:ShowMainPanel(3)
      end,
      iconID = "IconRecruit"
    })
  end
  table.insert(mainTabInputSummariesList, {
    actionName = "OpenRoomSelectPanel",
    func = function()
      Module.Room:ShowSelectRoomPanel()
    end,
    iconID = "IconRoom",
    displayData = {
      fcontrolFunc = function()
        local locSkipGuideStr = UGameVersionUtils.GetLauncherParamsByKey("customRoom")
        if locSkipGuideStr == "yes" then
          return true
        end
        local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
        local switchId = Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) and SwitchSystemID.SwitchSystemSOLRoom or SwitchSystemID.SwitchSystemMPRoom
        return Module.ModuleSwitcher:CheckModuleSwitcher(switchId) ~= EFirstLockResult.Disappear
      end
    }
  })
  if not IsConsole() then
    table.insert(mainTabInputSummariesList, {
      actionName = "LiveRadio",
      func = function()
        if Facade.UIManager:CheckAnyBlockUIIsLoading() then
          return
        end
        Module.LiveRadio:ShowMainPanel()
      end,
      iconID = "IconLiveRadio",
      displayData = {
        fcontrolFunc = function()
          return Module.LiveRadio:GetIsShowEntrance()
        end,
        updateEvt = Module.LiveRadio.Config.evtLiveRadioRefresh
      },
      reddot = {
        {
          obType = EReddotTrieObserverType.LiveRadio,
          key = "LiveRadioEntrance",
          reddotStyle = {
            reddotType = EReddotType.Normal
          }
        }
      }
    })
  end
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 2249-2253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnSubstageEnter]
Battlefi_truncated.OnSubstageEnter = function(self, subStage)
  Module.LobbyDisplay:SetMpScreenMaterial(ESubStage.MainFlowLobby, "Mp")
  Facade.HallSceneManager:FoceCallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "ResetSceneTexture")
  Module.LobbyDisplay:PlayHallVedio()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 2255-2261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnSwitchPreviousPageOfCarousel]
Battlefi_truncated.OnSwitchPreviousPageOfCarousel = function(self)
  if not IsHD() then
    return
  end
  self._wtBannerPanel._wtCarouseView:PreviousPage()
end

-- Original source @BattlefieldEntryMainPanel.lua, lines 2263-2269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnSwitchNextPageOfCarousel]
Battlefi_truncated.OnSwitchNextPageOfCarousel = function(self)
  if not IsHD() then
    return
  end
  self._wtBannerPanel._wtCarouseView:NextPage()
end

return Battlefi_truncated
