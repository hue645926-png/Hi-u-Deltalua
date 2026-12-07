-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>
-- Debug sources: @IrisWorldEntryMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisWorldEntr_truncated = {}

-- Original source @IrisWorldEntryMainPanel.lua, lines 56-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:Ctor].<upvalue:_OS_NoOpWidget>.<metatable>[string:__index]
IrisWorldEntr_truncated.Ctor_index = function()
  return function()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 62-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:Ctor]
IrisWorldEntr_truncated.Ctor = function(self)
  logerror("IrisWorldEntryMainPanel:Ctor")
  self._wtLobbyTopBar = self:Wnd("WBP_Common_LobbyTopBar", LobbyTopBar)
  self._wtLobbyBottomBar = self:Wnd("WBP_Common_LobbyBottomBar", LobbyBottomBar)
  if REGION_OVERSEAS and not self._wtLobbyBottomBar then
    self._wtLobbyBottomBar = self:Wnd("WBP_Common_LobbyBottomBar_OS", LobbyBottomBar)
  end
  if IsHD() then
    local mobileStartBtn = self:Wnd("wtPrepareRegion", UIWidgetBase)
    if mobileStartBtn then
      mobileStartBtn:Collapsed()
    end
    self._wtPrepareRegion = self:Wnd("WBP_Hall_StartPC", HallPrepareRegionHD)
    self._wtPrepareRegion:SelfHitTestInvisible()
  else
    local pcStartBtn = self:Wnd("WBP_Hall_StartPC", UIWidgetBase)
    if pcStartBtn then
      pcStartBtn:Collapsed()
    end
    self._wtPrepareRegion = self:Wnd("wtPrepareRegion", HallPrepareRegion)
  end
  self._wtPrepareRegion:SetPrepareLogic(PrepareLogic)
  self._wtPrepareRegion:SetMpOrSOL(false)
  self._wtBattleMainPanel = self:Wnd("wtBattleMainPanel", UIWidgetBase)
  self._wtNameModelPanel = self:Wnd("NameModelPanel", UIWidgetBase)
  self._wtBannerBox = self:Wnd("wtBannerBox", UIWidgetBase)
  self._wtBannerPanel = self:Wnd("wtBannerPanel", LobbyBannerView)
  self._wtActivityPanelBox = self:Wnd("wtActivityPanelBox", UIWidgetBase)
  self._wtActivityPanel = self:Wnd("wtActivityPanel", ActivityMainPage)
  if REGION_OVERSEAS then
    if not self._wtActivityPanelBox then
      self._wtActivityPanelBox = _OS_NoOpWidget
    end
    if not self._wtActivityPanel then
      self._wtActivityPanel = _OS_NoOpWidget
    end
  end
  self._wtActivityPanelBox:Collapsed()
  if REGION_OVERSEAS then
    local OverseaHallUITable = require("DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS")
    if IsHD() then
      OverseaHallUITable.BindHdReflowEntrance(self, "IrisWorldEntryMainPanel")
    else
      OverseaHallUITable.BindMobileReflowEntrance(self, "IrisWorldEntryMainPanel")
    end
  end
  self._wtSolChallengeRewardEntranceSlot = self:Wnd("ChallengeRewardSlot", UIWidgetBase)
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
  if DFHD_LUA == 1 then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary | Module.CommonBar.Config.ETopBarStyleFlag.Cybercafe | Module.CommonBar.Config.ETopBarStyleFlag.Recovery)
    self._MainTabInputSummaryV2 = {}
    self._MainTabInputSummaryV2_SideBar = {}
    self:_InitMainTabInputSummaryV2(self._MainTabInputSummaryV2)
    self:_InitMainTabInputSummaryV2(self._MainTabInputSummaryV2_SideBar, true)
    self:_OnRegRoomHD(self._MainTabInputSummaryV2)
    self:_OnRegRoomHD(self._MainTabInputSummaryV2_SideBar)
    Module.CommonBar:RegStackUINavInputSummary(self, {
      {
        actionName = "SwitchLobbyMode",
        func = self._ToggleBarSwitchMode,
        caller = self
      }
    })
  else
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  end
  Module.CommonBar:RegStackUITopBarTitle(self, "")
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    Module.CommonBar:RegStackUITopBarCurrencyTypeList(self, {
      ECurrencyClientId.SOLChallengeCoin,
      ECurrencyClientId.Diamond
    })
  else
    Module.CommonBar:RegStackUITopBarCurrencyTypeList(self, {
      ECurrencyClientId.Tina,
      ECurrencyClientId.Diamond
    })
  end
  Module.CommonBar:RegStackUITopBarNetSignal(self, true)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 260-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnRegRoomHD]
IrisWorldEntr_truncated.OnRegRoomHD = function(self, MainTabInputSummaryV2)
  loginfo("自建房开启 BattlefieldEntryMainPanel:_OnRegRoomHD(MainTabInputSummaryV2)", Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemSOLRoom))
  local roomIdx = -1
  for idx, v in pairs(MainTabInputSummaryV2) do
    if v.actionName == "OpenRoomSelectPanel" then
      roomIdx = idx
      break
    end
  end
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemSOLRoom) ~= EFirstLockResult.Open then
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

-- Original source @IrisWorldEntryMainPanel.lua, lines 292-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_RegBottomBarTab]
IrisWorldEntr_truncated.RegBottomBarTab = function(self)
  local tabTxtList = {}
  local tabTxtEnList = {}
  local lockDataList = {}
  local reddotTrieRegItemList = {}
  local tabConfig = Config.MobileMainPanelTabInfo
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    tabConfig = Config.MobileSOLChallengeMainPanelTabInfo
  end
  for index, tabInfo in ipairs(tabConfig) do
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
  local reddotTrieList = {}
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

-- Original source @IrisWorldEntryMainPanel.lua, lines 339-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnMainTabClicked]
IrisWorldEntr_truncated.OnMainTabClicked = function(self, curActiveIndex, lastActiveIndex)
  local tabInfo = Config.MobileMainPanelTabInfo[curActiveIndex]
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    tabInfo = Config.MobileSOLChallengeMainPanelTabInfo[curActiveIndex]
  end
  Module.Guide:SendMsg(EGuideMsgSig.IrisWorldEntryMainPanelBottomBarTabClicked, curActiveIndex, lastActiveIndex, tabInfo)
  if tabInfo and tabInfo.openFunc then
    tabInfo.openFunc()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 355-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnOpen]
IrisWorldEntr_truncated.OnOpen = function(self)
  LiteDownloadManager:SetMountGameMode(EMountGameMode.SOL)
  logerror("[xxww] [HOTPATCH_TEST] IrisWorldEntryMainPanel:OnOpen")
  self:_CheckModuleSwitcher()
  if not IsHD() then
    self._wtRankEntranceBox = self:Wnd("PlatformPaddingBox_1", UIWidgetBase)
    self._wtRankEntrance = self:Wnd("WBP_Hall_Season", UIWidgetBase)
    if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      self._wtRankEntranceBox:Collapsed()
    else
      self._wtRankEntranceBox:SelfHitTestInvisible()
      self._wtRankEntrance:InitRankEntrance(Module.Ranking.Config.RankModeType.Ranking)
    end
    if REGION_OVERSEAS and self._wtRankEntranceBox then
      local DirectLoginLogic = require("DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS")
      if DirectLoginLogic.IsV2() then
        self._wtRankEntranceBox:Collapsed()
      end
    end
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
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self._OnSeasonLevelUp, self)
  self:AddLuaEvent(Server.ActivityServer.Events.evtActivityInfoUpdate, self._OnMainPageLoad, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnTmpRelayConnected, self._OnReconnectLoginOperate, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtLayerBinaryKeyReset, self._OnLayerBinaryKeyReset, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtOnLobbyBannerDataLoaded, self._OnLobbyBannerDataLoaded, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtOnLobbyEntranceDataLoaded, self._OnLobbyEntranceDataLoaded, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtOnCultureChanged, self._OnCultureChanged, self)
  self:AddLuaEvent(Server.RecruitServer.Events.evtOnRecruitmentEnded, self._RecruitEnded, self)
  self:AddLuaEvent(LuaGlobalEvents.evtLobbySceneLoaded, self._OnRefreshModel, self)
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtStartCameraMove, self._OnStartCameraMove, self)
  self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtEndCharacterAnimPlayEnd, self._OnCharacterAnimPlayEnd, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self._OnMainRoleLeft, self)
  self:AddLuaEvent(Module.FacePop.Config.evtFacePopClosed, self._OnFacePopClosed, self)
  self:AddLuaEvent(Module.FacePop.Config.evtFacePopJumped, self._OnFacePopJumped, self)
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Add(self._OnNotifyResolutionResized, self)
  self:AddLuaEvent(Module.Moss.Config.evtMossPanelOnShow, self._OnMossPanelOnShow, self)
  self:AddLuaEvent(Module.Moss.Config.evtMossPanelOnHide, self._OnMossPanelOnHide, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtInventoryFetchFinished, self._OnReconnected, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtHeroCardReddotsChanged, self._OnReconnected, self)
  self:AddLuaEvent(Server.SettlementServer.Events.evtInventoryCollectionFetchFinished, self._OnRefreshCharacter, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtBossModeUsedHeroIdChanged, self._OnRefreshCharacter, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamModesChanged, self._OnRefreshLobby, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
  if ctrl then
  end
  Module.LobbyDisplay:SetWearSuit(true)
  if Module.IrisSafeHouse.JumpParam then
    local jumpMode = Module.IrisSafeHouse.JumpParam.jumpMode
    local needWait = false
    if jumpMode == 0 then
      needWait = true
    elseif jumpMode == 1 then
      local redirectParam2 = Module.IrisSafeHouse.JumpParam.jumpParam[2]
      if redirectParam2 == 1 then
        needWait = true
      end
    end
    if needWait then
      self.timer = Timer:NewIns(0.1, 0)
      self.timer:AddListener(self.CheckSandBoxResourceComplete, self)
      self.timer:Start()
    else
      Module.GameMode:JumpToSubMode(Module.IrisSafeHouse.JumpParam)
      Module.IrisSafeHouse.JumpParam = nil
    end
  end
  if LiteDownloadManager:IsSupportLitePackage() then
    LiteDownloadManager:StartCheckModuleInfosAsync()
  else
  end
  if Server.AccountServer:IsInRoom() then
    logwarning("IrisWorldEntryMainPanel:OnOpen GotoRoom")
    Module.Room:GoBackRoom()
  end
  Server.ActivityServer:ResetActLastTriggerTime()
  Server.ActivityServer:InitActivityInfo()
  LiteDownloadManager:ResetAllDownloadedQuestIDs()
  self._wtBannerBox:Collapsed()
  Server.ModuleUnlockServer:ReqGetLobbyBannerData(CreateCallBack(self._OnLobbyBannerDataLoaded, self))
  if not IsHD() then
    Server.ModuleUnlockServer:ReqGetLobbyEntranceData(CreateCallBack(self._OnLobbyEntranceDataLoaded, self))
  end
  if Module.Jump:HasJumpSingleInWait() then
    Timer.DelayCall(2, function()
      Module.Jump:TriggerJumpModeSuccess()
    end)
  end
  Module.Quest:ShowUpdateQuestTips()
  self:CheckNeedJumpToArena()
  self:CheckLiteWifiDownload()
  Module.Safe:CheckWeakBoot()
  self:_TryCreateSOLChallengeRewardEntrance()
  if REGION_OVERSEAS and not IsConsole() then
    self:_StartH5LiveContestInfoPolling()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 532-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_TryCreateSOLChallengeRewardEntrance]
IrisWorldEntr_truncated.TryCreateSOLChallengeRewardEntrance = function(self)
  if not Module.LobbySOLChallenge:CheckInSOLChallengeMode() or not Module.LobbySOLChallenge:CheckSOLChallengeOpenTime() then
    return
  end
  if not self._wtSolChallengeRewardEntranceSlot then
    logwarning("IrisWorldEntryMainPanel:_TryCreateSOLChallengeRewardEntrance: self._wtSolChallengeRewardEntranceSlot is nil")
    return
  end
  local weakIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengeRewardEntrance, self._wtSolChallengeRewardEntranceSlot, nil)
  self._solChallengeRewardEntranceInsId = instanceId
  if IsHD() then
    local uiIns = getfromweak(weakIns)
    if uiIns then
      uiIns:SetNavGroup(self._navMgr)
    end
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 552-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:CheckNeedJumpToArena]
IrisWorldEntr_truncated.CheckNeedJumpToArena = function(self)
  if Module.IrisSafeHouse:GetNeedJumpToArena() then
    Module.IrisSafeHouse:SetNeedJumpToArena(false)
    Module.LobbyDisplay:SetAllAnimEnd()
    Module.SandBoxMap:JumpToArena()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 560-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:CheckLiteWifiDownload]
IrisWorldEntr_truncated.CheckLiteWifiDownload = function(self)
  self.HDResModuleName = "HDRuntimeCollection"
  if not Module.Guide:IsNewPlayerGuideFinished() then
    loginfo("BattlefieldEntryMainPanel:OnShow new player guide has not  finished, skip lite package check logics")
    if Module.ExpansionPackCoordinator:IsSupportLitePackage() then
      Module.ExpansionPackCoordinator:CheckIfAutoDownloadPacks(1)
    end
    return
  end
  if Module.ExpansionPackCoordinator:IsMobileOrMobileEditor() then
    if LiteDownloadManager:IsSupportLitePackage() then
      local keyToPop = "FirstPopDownloadWindowForCNHDResSHE4"
      local keyToCheckDownload = "UserNeedCheckAndDownloadHDSHE4"
      local deviceLevel = PerfGearPipelineInst:GetDeviceLevel()
      local freeSpace = LiteDownloadManager:GetDeviceFreeSpace()
      local HD_LiteDownloadGBNum = 1073741824
      local spaceGB = freeSpace / HD_LiteDownloadGBNum
      local bBeginDonloadHD = false
      if IsBuildRegionCN() then
        loginfo("[IrisWorldEntryMainPanel] OnShow IsBuildRegionCN deviceLevel:" .. tostring(deviceLevel))
        local bNeedHD = Facade.ConfigManager:GetBoolean("LITE_NEED_UPDATE_HD_FLAG", false)
        local HDState = LiteDownloadManager:IsHDDownloadStatus()
        if 0 < deviceLevel and deviceLevel <= HD_WIFI_DOWNLOAD_MODEL_LEVEL_CN and bNeedHD == false and HDState == false then
          loginfo("[IrisWorldEntryMainPanel] OnShow CN check BeforeLoginHD")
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
        loginfo("[IrisWorldEntryMainPanel] OnShow IsBuildRegionGlobal deviceLevel:" .. tostring(deviceLevel))
        loginfo("[IrisWorldEntryMainPanel] OnShow IsBuildRegionGlobal spaceGB:" .. tostring(spaceGB))
        if deviceLevel > HD_WIFI_DOWNLOAD_MODEL_LEVEL_GLOBAL and 5 < spaceGB then
          loginfo("[IrisWorldEntryMainPanel] OnShow Global check BeforeLoginHD")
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
        LiteDownloadManager:CheckWIFIDownloadQuests(1)
      end
    end
  elseif Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    Module.ExpansionPackCoordinator:CheckIfAutoDownloadPacks(1)
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 703-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_UpdateDailyTask]
IrisWorldEntr_truncated.UpdateDailyTask = function(self, moduleId, isUnlock)
  Server.ModuleUnlockServer:ReqGetLobbyBannerData()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 719-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_ToggleBarSwitchMode]
IrisWorldEntr_truncated.ToggleBarSwitchMode = function(self)
  if Module.Moss:GetMossIsShowed() then
    Module.Moss:HideMoss()
    return
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIBack)
  Module.CommonBar:ShowBarSwitchMode()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbySwitchToMP)
  else
    LogAnalysisTool.SignButtonClicked(10120010)
  end
  if IsHD() and WidgetUtil.IsGamepad() then
    local UDFMGameHudDelegates = import("DFMGameHudDelegates")
    logwarning("IrisWorldEntryMainPanel:_ToggleBarSwitchMode(), Simulated pressing down")
    Module.GVoice:OnButtonMicrophonePress_PC_CPP(true)
    
    local function fOnKeyUp(inKeyEvent)
      local UKismetInputLibrary = import("KismetInputLibrary")
      local key = UKismetInputLibrary.GetKey(inKeyEvent)
      if key.KeyName == "Gamepad_Special_Left" then
        logwarning("IrisWorldEntryMainPanel:_ToggleBarSwitchMode(), Simulated releasing")
        Module.GVoice:OnButtonMicrophonePress_PC_CPP(false)
        if self._OnKeyUpEventHandle then
          UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleKeyUpEvent:Remove(self._OnKeyUpEventHandle)
          self._OnKeyUpEventHandle = nil
        end
      end
    end
    
    self._OnKeyUpEventHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleKeyUpEvent:Add(fOnKeyUp)
  end
  logerror("[IrisWorld] click esc")
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 761-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_ToggleSettingEntrance]
IrisWorldEntr_truncated.ToggleSettingEntrance = function(self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIBack)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbySetting)
  else
    LogAnalysisTool.SignButtonClicked(10120010)
  end
  logerror("[BattleField] mp click esc")
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 780-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnClose]
IrisWorldEntr_truncated.OnClose = function(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  Module.ExpansionPackCoordinator:PauseAll()
  logerror("IrisWorldEntryMainPanel:OnClose")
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
  self:RemoveLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock)
  if self._wtSolChallengeRewardEntranceSlot then
    Facade.UIManager:ClearSubUIByParent(self, self._wtSolChallengeRewardEntranceSlot)
  end
  if REGION_OVERSEAS and not IsConsole() then
    self:_StopH5LiveContestInfoPolling()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 815-926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnActivate]
IrisWorldEntr_truncated.OnActivate = function(self)
  loginfo("[v_dzhanshen] IrisWorldEntryMainPanel:OnActivate")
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
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self._OnSeasonLevelUp, self)
  self:AddLuaEvent(Server.ActivityServer.Events.evtActivityInfoUpdate, self._OnMainPageLoad, self)
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnTmpRelayConnected, self._OnReconnectLoginOperate, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtLayerBinaryKeyReset, self._OnLayerBinaryKeyReset, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtOnLobbyBannerDataLoaded, self._OnLobbyBannerDataLoaded, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtOnLobbyEntranceDataLoaded, self._OnLobbyEntranceDataLoaded, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtOnCultureChanged, self._OnCultureChanged, self)
  self:AddLuaEvent(Server.RecruitServer.Events.evtOnRecruitmentEnded, self._RecruitEnded, self)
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
  self:AddLuaEvent(Server.HeroServer.Events.evtBossModeUsedHeroIdChanged, self._OnRefreshCharacter, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamModesChanged, self._OnRefreshLobby, self)
  Module.LobbyDisplay:SetWearSuit(true)
  if Module.IrisSafeHouse.JumpParam then
    local jumpMode = Module.IrisSafeHouse.JumpParam.jumpMode
    local needWait = false
    if jumpMode == 0 then
      needWait = true
    elseif jumpMode == 1 then
      local redirectParam2 = Module.IrisSafeHouse.JumpParam.jumpParam[2]
      if redirectParam2 == 1 then
        needWait = true
      end
    end
    if needWait then
      self.timer = Timer:NewIns(0.1, 0)
      self.timer:AddListener(self.CheckSandBoxResourceComplete, self)
      self.timer:Start()
    else
      Module.GameMode:JumpToSubMode(Module.IrisSafeHouse.JumpParam)
      Module.IrisSafeHouse.JumpParam = nil
    end
  end
  if LiteDownloadManager:IsSupportLitePackage() then
    LiteDownloadManager:StartCheckModuleInfosAsync()
  else
  end
  if Server.AccountServer:IsInRoom() then
    logwarning("IrisWorldEntryMainPanel:OnOpen GotoRoom")
    Module.Room:GoBackRoom()
  end
  Server.ActivityServer:InitActivityInfo()
  LiteDownloadManager:ResetAllDownloadedQuestIDs()
  self._wtBannerBox:Collapsed()
  Server.ModuleUnlockServer:ReqGetLobbyBannerData(CreateCallBack(self._OnLobbyBannerDataLoaded, self))
  if not IsHD() then
    Server.ModuleUnlockServer:ReqGetLobbyEntranceData(CreateCallBack(self._OnLobbyEntranceDataLoaded, self))
  end
  if Module.Jump:HasJumpSingleInWait() then
    Timer.DelayCall(2, function()
      Module.Jump:TriggerJumpModeSuccess()
    end)
  end
  Module.Quest:ShowUpdateQuestTips()
  self:CheckNeedJumpToArena()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 928-944.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnDeactivate]
IrisWorldEntr_truncated.OnDeactivate = function(self)
  loginfo("[v_dzhanshen] IrisWorldEntryMainPanel:OnDeactivate")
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

-- Original source @IrisWorldEntryMainPanel.lua, lines 946-949.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnReconnectLoginOperate]
IrisWorldEntr_truncated.OnReconnectLoginOperate = function(self)
  Server.FriendServer:FetchApplyPlayerList()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 951-1005.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnShow].<upvalue:(*no name)>
IrisWorldEntr_truncated.OnShow = function(self)
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
  if ctrl then
    if self.ScreenMaterialLoadedHandle then
      if ctrl.OnLobbyScreenMaterialLoadComplete then
        ctrl.OnLobbyScreenMaterialLoadComplete:Remove(self.ScreenMaterialLoadedHandle)
      end
      self.ScreenMaterialLoadedHandle = nil
    end
    if ctrl.OnLobbyScreenMaterialLoadComplete then
      self.ScreenMaterialLoadedHandle = ctrl.OnLobbyScreenMaterialLoadComplete:Add(self.OnScreenMaterialLoadedComplete, self)
    end
  end
  self:AddLuaEvent(Server.LobbySOLChallengeServer.Events.evtOnRollRoundPlayerInfoUpdated, self.CheckSwitchLobby, self)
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
  loginfo("IrisWorldEntryMainPanel:OnShow")
  if IsHD() then
    self:_InitShortcuts()
  end
  self._startMoveCamera = false
  self:_InitNameModelItems()
  Module.IrisSafeHouse.Config.evtSafeHouseHUDOpenAnimFinish:Invoke()
  Module.LobbyDisplay:EnterLobbyDisplayPerfGear()
  Server.FrontEndChatServer:SetChatInLobby(true)
  if REGION_OVERSEAS then
    require("DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS").OnHallReflowShow(self)
  end
  self:ShowAnnouncement()
  if Module.SandBoxMap:CheckNeedJumpToArmedForce() then
    Module.SandBoxMap:SetNeedJumpToArmedForce(false)
    if not Module.ArmedForce:HasOutfitFlowFlag() then
      Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.PrepareFlow)
    end
  end
  self:CheckSwitchLobby()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1007-1071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:CheckSwitchLobby]
IrisWorldEntr_truncated.CheckSwitchLobby = function(self)
  local bInChallenge = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  local bModeOpen = Server.LobbySOLChallengeServer:IsModeOnOpen()
  local bRoundFin = Server.LobbySOLChallengeServer:CheckCurRoundIsFinished()
  local bAdvSettle = Server.LobbySOLChallengeServer:CheckIsInAdvanceSettleState()
  loginfo("IrisWorldEntryMainPanel:CheckSwitchLobby bInChallenge:", bInChallenge, "bModeOpen:", bModeOpen, "bRoundFin:", bRoundFin, "bAdvSettle:", bAdvSettle)
  if bInChallenge and bModeOpen and bRoundFin and not bAdvSettle then
    local bSkip = Facade.ConfigManager:GetBoolean("SkipCheckJumpToNormalSOL", false)
    if not bSkip then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.SOLChallengeFinished)
      Facade.ConfigManager:SetBoolean("SkipCheckJumpToNormalSOL", true)
    end
    local bCheck = Facade.ConfigManager:GetBoolean("NeedCheckJumpToNormalSOL", false)
    if bCheck then
      Facade.ConfigManager:SetBoolean("NeedCheckJumpToNormalSOL", false)
      
      local function fCallback()
        local matchMode = Server.GameModeServer:GetUnknownGameMode()
        Server.GameModeServer:SetMatchMode(matchMode, nil, false)
        Server.GameModeServer:SetMatchModes({matchMode})
        Module.Team:EnterSafeHouse()
      end
      
      if Server.TeamServer:IsInTeam() then
        Server.TeamServer:ExitTeam(fCallback)
      else
        fCallback()
      end
    else
      loginfo("IrisWorldEntryMainPanel:CheckSwitchLobby bRoundFin, trigger DoSOLChallengeLobbySettlement")
      Module.Settlement:DoSOLChallengeLobbySettlement()
    end
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() and not Server.LobbySOLChallengeServer:IsModeOnOpen() then
    local bCheck = Facade.ConfigManager:GetBoolean("NeedCheckJumpToNormalSOL", false)
    if bCheck then
      Facade.ConfigManager:SetBoolean("NeedCheckJumpToNormalSOL", false)
    end
    
    local function fCallback()
      local matchMode = Server.GameModeServer:GetUnknownGameMode()
      Server.GameModeServer:SetMatchMode(matchMode, nil, false)
      Server.GameModeServer:SetMatchModes({matchMode})
      Module.Team:EnterSafeHouse()
    end
    
    if Server.TeamServer:IsInTeam() then
      Server.TeamServer:ExitTeam(fCallback)
    else
      fCallback()
    end
  else
    local matchMode = Server.GameModeServer:GetMatchMode()
    local bSwitch = Module.LobbySOLChallenge:CheckSwitchLobby(matchMode)
    if not bSwitch and not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      self:CheckJumpSandBoxMap()
    end
    if not bSwitch then
      loginfo("IrisWorldEntryMainPanel:CheckSwitchLobby bRoundFin, trigger DoSOLChallengeLobbySettlement")
      Module.Settlement:DoSOLChallengeLobbySettlement()
    end
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1073-1084.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:CheckJumpSandBoxMap]
IrisWorldEntr_truncated.CheckJumpSandBoxMap = function(self)
  if Module.SandBoxMap:CheckNeedJumpToSandBoxMap() then
    Module.SandBoxMap:SetNeedJumpToSandBoxMap(false)
    Module.SandBoxMap:Jump()
  elseif isvalid(self) and not self._showSOLChallengeSignUpTipHandler then
    self._showSOLChallengeSignUpTipHandler = Timer:NewIns(3, 0)
    self._showSOLChallengeSignUpTipHandler:AddListener(self.CheckShowSOLChallengeSignUpTip, self)
    self._showSOLChallengeSignUpTipHandler:Start()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1086-1092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_osDeferOrigScreenMaterialFn]
IrisWorldEntr_truncated.osDeferOrigScreenMaterialFn = function(self)
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  if curSubStage == ESubStage.MainFlowLobby then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "ResetSceneTexture")
    Module.LobbyDisplay:PlayHallVedio()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1094-1137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnHide]
IrisWorldEntr_truncated.OnHide = function(self)
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.MainFlowLobby)
  if ctrl and self.ScreenMaterialLoadedHandle then
    if ctrl.OnLobbyScreenMaterialLoadComplete then
      ctrl.OnLobbyScreenMaterialLoadComplete:Remove(self.ScreenMaterialLoadedHandle)
    end
    self.ScreenMaterialLoadedHandle = nil
  end
  self:RemoveLuaEvent(Server.LobbySOLChallengeServer.Events.evtOnRollRoundPlayerInfoUpdated)
  self:ReleaseSOLChallengeSignUpTipHandler()
  Server.FrontEndChatServer:SetChatInLobby(false)
  Server.FrontEndChatServer.Events.evtHideAnnouncement:Invoke()
  Server.MossServer.Events.evtHideMoss:Invoke()
  if not IsHD() then
    self:RemoveLuaEvent(Server.FrontEndChatServer.Events.evtShowAnnouncement)
  end
  if DFMGameNotch:IsFoldDevice() and self.statusHandle then
    DFMGameNotch.OnFoldStatusChanged:Remove(self.statusHandle)
    self.statusHandle = nil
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
  end
  loginfo("IrisWorldEntryMainPanel:OnHide")
  if self._announcementTimer then
    self._announcementTimer:Release()
    self._announcementTimer = nil
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1139-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnShowBegin]
IrisWorldEntr_truncated.OnShowBegin = function(self)
  logwarning("IrisWorldEntryMainPanel:OnShowBegin")
  if IsHD() then
    Server.MossServer.Events.evtShowMoss:Invoke()
  end
  Module.IrisSafeHouse.Config.evtSafeHouseHUDOpenAnimStart:Invoke()
  Module.IrisSafeHouse.Field._bOpeningMainPanelByGameFlowChange = false
  if DFHD_LUA == 1 then
    self:_EnableGamepadFeature()
  else
    Module.CommonBar:BindPersistentBackHandler(self._OnQuitBtnClick, self)
    Module.CommonBar:RegStackUIBeforeBackConfirm(self, Module.SystemSetting.Config.Loc.ConfirmQuitLogin)
    self:_RegBottomBarTab()
    if self._wtLobbyBottomBar then
      self._wtLobbyBottomBar:UpdateBarByCurStackUI(self)
    end
  end
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    logwarning("IrisWorldEntryMainPanel - SOLChallenge popup phase 1 Settlement")
    Module.Settlement:TryOpenSettlementUIWithPromise("solchallenge")
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1176-1200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:ShowAnnouncement]
IrisWorldEntr_truncated.ShowAnnouncement = function(self)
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

-- Original source @IrisWorldEntryMainPanel.lua, lines 1202-1215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnHideBegin]
IrisWorldEntr_truncated.OnHideBegin = function(self)
  loginfo("IrisWorldEntryMainPanel:OnHideBegin")
  Module.IrisSafeHouse.Config.evtIrisWorldEntryOnHideBegin:Invoke()
  if IsHD() then
    self:_RemoveShortcuts()
    self:_DisableGamepadFeature()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1217-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_InitShortcuts]
IrisWorldEntr_truncated.InitShortcuts = function(self)
  local navActions = {}
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemActivity) == EFirstLockResult.Disappear then
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1259-1274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_RemoveShortcuts]
IrisWorldEntr_truncated.RemoveShortcuts = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._hActionBack then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._hActionBack)
    self._hActionBack = nil
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1276-1281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnQuitBtnClick]
IrisWorldEntr_truncated.OnQuitBtnClick = function(self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Module.Login:BackToLogin()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1283-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnSettingBtnClick]
IrisWorldEntr_truncated.OnSettingBtnClick = function(self)
  Module.SystemSetting:ShowSystemSettingMainView()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1287-1289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnCollectionBtnClick]
IrisWorldEntr_truncated.OnCollectionBtnClick = function(self)
  Module.Collection:ShowMainPanel()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1291-1298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnActivityBtnClick]
IrisWorldEntr_truncated.OnActivityBtnClick = function(self)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyActivity)
  else
    LogAnalysisTool.SignButtonClicked(10030030)
  end
  Module.Activity:ShowActivityPanel()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1300-1303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnDownloadBtnClick]
IrisWorldEntr_truncated.OnDownloadBtnClick = function(self)
  Module.LitePackage:ShowMainPanel()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1308-1310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnRecruitBtnClick]
IrisWorldEntr_truncated.OnRecruitBtnClick = function(self)
  Module.Recruit:ShowMainPanel()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1312-1314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnInviteBtnClick]
IrisWorldEntr_truncated.OnInviteBtnClick = function(self)
  Module.Social:OpenInvitePanel()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1316-1323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnMailBtnClick]
IrisWorldEntr_truncated.OnMailBtnClick = function(self)
  Module.Mail:ShowMainPanel(Module.Mail.Config.ESocialType.Mail)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyMail)
  else
    LogAnalysisTool.SignButtonClicked(10120005)
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1325-1327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnFriendBtnClick]
IrisWorldEntr_truncated.OnFriendBtnClick = function(self)
  Module.Mail:ShowFriendPanel()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1329-1336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnChatBtnClick]
IrisWorldEntr_truncated.OnChatBtnClick = function(self)
  Module.Mail:ShowMainPanel(Module.Mail.Config.ESocialType.Chat)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyChat)
  else
    LogAnalysisTool.SignButtonClicked(10120009)
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1338-1345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnStoreBtnClick]
IrisWorldEntr_truncated.OnStoreBtnClick = function(self)
  Module.Store:ShowMainPanel()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyStore)
  else
    LogAnalysisTool.SignButtonClicked(10120005)
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1347-1349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnPlayerInfoBtnClick]
IrisWorldEntr_truncated.OnPlayerInfoBtnClick = function(self)
  Module.RoleInfo:ShowMainPanel()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1351-1358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnBPBtnClick]
IrisWorldEntr_truncated.OnBPBtnClick = function(self)
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyBattlePass)
  else
    LogAnalysisTool.SignButtonClicked(10030028)
  end
  Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain, Module.BattlePass.Field.eBPOriginType.SOL)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1360-1375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnMossPanelOnShow]
IrisWorldEntr_truncated.OnMossPanelOnShow = function(self)
  self._bHideAnnouncement = true
  if DFHD_LUA == 0 then
    self._wtLobbyBottomBar:ShowBtnsPanel(false)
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

-- Original source @IrisWorldEntryMainPanel.lua, lines 1377-1387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnMossPanelOnHide]
IrisWorldEntr_truncated.OnMossPanelOnHide = function(self)
  self._bHideAnnouncement = false
  if DFHD_LUA == 0 then
    self._wtLobbyBottomBar:ShowBtnsPanel(true)
  else
    Server.FrontEndChatServer:SetCanOpenAnouncement(true)
    Module.Chat:OnStackUIChatStateSwitch(UIName2ID.MossMainPanel, EStackAction.Pop)
  end
  self:ShowAnnouncement()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1389-1394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_RefreshMailAndFriendRedDot]
IrisWorldEntr_truncated.RefreshMailAndFriendRedDot = function(self)
  local totalNewMail = Server.MailServer:GetNewMailTotalNum()
  local applyNewFriend = Module.Friend:GetNewFriendApplyNum()
  self:_SetLabelRedDot(applyNewFriend, self._wtFriendReddot, false)
  self:_SetLabelRedDot(totalNewMail, self._wtMailReddot, false)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1396-1404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnRefreshModel]
IrisWorldEntr_truncated.OnRefreshModel = function(self, curSubStageType)
  if curSubStageType and curSubStageType == ESubStage.MainFlowLobby and Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    Module.LobbyDisplay:SwitchMainFlow2()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1406-1408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnRefreshCharacter]
IrisWorldEntr_truncated.OnRefreshCharacter = function(self)
  Module.LobbyDisplay:SetMainFlowSetCharacterInfo(EMainFlowCtrlType.MainFlowCtrl_SOL, true)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1411-1434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_SetLabelRedDot]
IrisWorldEntr_truncated.SetLabelRedDot = function(self, num, dotWidget, showNum)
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

-- Original source @IrisWorldEntryMainPanel.lua, lines 1439-1453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_InitNameModelItems]
IrisWorldEntr_truncated.InitNameModelItems = function(self)
  loginfo("IrisWorldEntryMainPanel:_InitNameModelItems")
  self._nameModeItems = {}
  local promiseGroup = {}
  for i = 1, 3 do
    local teamModeItem = self:Wnd(string.format("WBP_Hall_TeamModelItem_%s", tostring(i)), UIWidgetBase)
    if teamModeItem and teamModeItem.Collapsed then
      teamModeItem:Collapsed()
      table.insert(self._nameModeItems, teamModeItem)
    end
  end
  self:_RefreshModelItems()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1461-1467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_RefreshModelItemsPosBySlot].<upvalue:WorldSpace2WidgetSpace>
IrisWorldEntr_truncated.RefreshModelItemsPosBySlot = function(worldLoc, parentWidget)
  local playerCtrl = GameplayStatics.GetPlayerController(GetWorld(), 0)
  local screenLoc = Module.LobbyDisplay.ProjectWorldToScreen(playerCtrl, worldLoc, true)
  local uiLoc = SlateBlueprintLibrary.ScreenToWidgetLocal(GetWorld(), parentWidget:GetCachedGeometry(), screenLoc, nil)
  return uiLoc
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1470-1536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_RefreshModelItems]
IrisWorldEntr_truncated.RefreshModelItems = function(self)
  loginfo("IrisWorldEntryMainPanel:_RefreshModelItems")
  if self._nameModeItems == nil then
    loginfo("IrisWorldEntryMainPanel:_RefreshModelItems aborted no ModelItems!")
    return
  end
  loginfo("IrisWorldEntryMainPanel:#_nameModeItems", #self._nameModeItems)
  for index, teamModeItem in ipairs(self._nameModeItems) do
    if teamModeItem.ToggleListeners then
      teamModeItem:ToggleListeners(false)
    end
    teamModeItem:Collapsed()
  end
  if Module.LobbyDisplay.IsInCustomTeam() then
    local displayCtrl = Module.LobbyDisplay
    local members = Server.TeamServer:GetMembers()
    logwarning("IrisWorldEntryMainPanel:membersNums", table.nums(members))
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
        loginfo("IrisWorldEntryMainPanel:_RefreshModelItems item aborted")
      end
    end
  else
  end
  self:TryAddDelegate()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1538-1594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_RefreshModelItemsPos]
IrisWorldEntr_truncated.RefreshModelItemsPos = function(self)
  if self._startMoveCamera then
    loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos _startMoveCamera = false")
    return
  end
  loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos")
  if self._nameModeItems == nil then
    loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos aborted no ModelItems!")
    return
  end
  loginfo("IrisWorldEntryMainPanel:#_nameModeItems", #self._nameModeItems)
  local displayCtrl = Module.LobbyDisplay
  if displayCtrl.IsInCustomTeam() then
    local members = Server.TeamServer:GetMembers()
    logwarning("IrisWorldEntryMainPanel:membersNums", table.nums(members))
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
  else
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1608-1616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnJoinTeam]
IrisWorldEntr_truncated.OnJoinTeam = function(self)
  local info = Server.TeamServer:GetMembers()
  for k, v in pairs(info) do
    if v.PlayerID ~= Server.AccountServer:GetPlayerId() then
      Module.LobbyDisplay:RefreshPlayerModelByInfo(EMainFlowCtrlType.MainFlowCtrl_SOL, v)
    end
  end
  self:_RefreshModelItems()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1618-1623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnLeaveTeam]
IrisWorldEntr_truncated.OnLeaveTeam = function(self, myteamid, teamid, isrepeat)
  if not isrepeat then
    self:_OnMainRoleLeft()
  end
  self:_RefreshModelItems()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1625-1632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnTeammateJoined]
IrisWorldEntr_truncated.OnTeammateJoined = function(self, playerId)
  local info = Server.TeamServer:GetMemberById(playerId)
  Module.LobbyDisplay:RefreshPlayerModelByInfo(EMainFlowCtrlType.MainFlowCtrl_SOL, info)
  if not IsHD() then
    Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_SOL)
  end
  self:_RefreshModelItems()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1634-1640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnTeammateLeft]
IrisWorldEntr_truncated.OnTeammateLeft = function(self)
  Module.LobbyDisplay:ClearPlayerModel(EMainFlowCtrlType.MainFlowCtrl_SOL)
  if not IsHD() then
    Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_SOL)
  end
  self:_RefreshModelItems()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1646-1649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnTeamMemberChanged]
IrisWorldEntr_truncated.OnTeamMemberChanged = function(self)
  self:_OnRefreshCharacter()
  self:_RefreshModelItems()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1651-1662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnTeamMemberEquipChanged]
IrisWorldEntr_truncated.OnTeamMemberEquipChanged = function(self, playerInfo, addEquips, removeEquips, reModel, reName)
  Module.LobbyDisplay:RefreshTeammateByEquipChange(EMainFlowCtrlType.MainFlowCtrl_SOL, playerInfo, addEquips, removeEquips, reModel)
  if reName or reModel then
    self:_RefreshModelItems()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1670-1671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_CheckShowModule]
IrisWorldEntr_truncated.CheckShowModule = function(self)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1673-1675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnCultureChanged]
IrisWorldEntr_truncated.OnCultureChanged = function(self)
  Server.ModuleUnlockServer:ReqGetLobbyBannerData()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1677-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_ShowModuleNtf]
IrisWorldEntr_truncated.ShowModuleNtf = function(self, moduleId)
  Server.ModuleUnlockServer:ReqGetLobbyBannerData()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1681-1685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnSeasonLevelUp]
IrisWorldEntr_truncated.OnSeasonLevelUp = function(self, seasonLv, preSeasonLv, bActive)
  if preSeasonLv < seasonLv and bActive == true and Server.RoleInfoServer.deltaExp > 0 then
    Server.ModuleUnlockServer:ReqGetLobbyBannerData()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1687-1692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_CheckModuleSwitcher]
IrisWorldEntr_truncated.CheckModuleSwitcher = function(self)
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemActivity) == EFirstLockResult.Disappear then
    loginfo("[ModuleDailyTask] SOL CheckModuleSwitcher ActivityModule is close")
    self._wtActivityPanelBox:Collapsed()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1694-1704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:TryAddDelegate]
IrisWorldEntr_truncated.TryAddDelegate = function(self)
  if ULuautils.IsObjValid(self._cameraMovedDoneDelegate) then
    return
  end
  local cameraMovedDoneDelegate = Facade.HallSceneManager:TryGetSceneCameraMovedDone(ESubStage.MainFlowLobby)
  if cameraMovedDoneDelegate ~= nil then
    self._cameraMovedDoneDelegate = cameraMovedDoneDelegate:Add(self._OnEndCameraMove, self)
    logwarning("[darc] 正在监听HallCameraMovedDone")
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1710-1713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnHeroSelectedChanged]
IrisWorldEntr_truncated.OnHeroSelectedChanged = function(self, _)
  self:_RefreshModelItems()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1715-1727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnStartMatching]
IrisWorldEntr_truncated.OnStartMatching = function(self)
  if DFHD_LUA ~= 1 then
    logerror("[IrisWorldEntryMainPanel] start matching")
    Facade.UIManager:AsyncShowUI(UIName2ID.CommonMatchTime)
  elseif Module.IrisSafeHouse.Field:GetMatchTipsHD() == nil then
    local function _OnTipsLoaded(uiIns)
      Module.IrisSafeHouse.Field:SetMatchTipsHD(uiIns)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.SafeHouseTipsHD, _OnTipsLoaded)
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1729-1734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnPrepareJoinMatch]
IrisWorldEntr_truncated.OnPrepareJoinMatch = function(self)
  if self._tabHandle then
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1742-1745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnNotifyResolutionResized]
IrisWorldEntr_truncated.OnNotifyResolutionResized = function(self)
  self:_RefreshModelItems()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1750-1753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnMasterTabClicked]
IrisWorldEntr_truncated.OnMasterTabClicked = function(self)
  self._masterTabHandle = Module.ModuleSwitcher:ModuleOpenByCheck(SwitchSystemID.SwitchSystemHeroLobby, UIName2ID.HeroMainPanel)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1755-1757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnCollectionTabClicked]
IrisWorldEntr_truncated.OnCollectionTabClicked = function(self)
  self._collectionTabHandle = Facade.UIManager:AsyncShowUI(UIName2ID.CollectionMainPanel)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1759-1761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnEquipTabClicked]
IrisWorldEntr_truncated.OnEquipTabClicked = function(self)
  self._equipTabHandle = Module.ArmedForce:ShowMainMPPanel()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1768-1770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnActivityJumpClicked]
IrisWorldEntr_truncated.OnActivityJumpClicked = function(self)
  Module.Activity:ShowActivityPanel()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1772-1788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnAnimFinished].<upvalue:(*no name)>
IrisWorldEntr_truncated.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Hal_SOL_Main_In then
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

-- Original source @IrisWorldEntryMainPanel.lua, lines 1795-1799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_GetNameModelItemByInstId]
IrisWorldEntr_truncated.GetNameModelItemByInstId = function(self, instId)
  local weakInst = Facade.UIManager:GetSubUI(self, UIName2ID.BattlefieldEntryTeamModelItem, instId)
  local uiInst = getfromweak(weakInst)
  return uiInst
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1801-1807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:CheckSandBoxResourceComplete]
IrisWorldEntr_truncated.CheckSandBoxResourceComplete = function(self)
  if Module.SandBoxMap:CheckCanOpenSandBox() then
    self.timer:Stop()
    Module.GameMode:JumpToSubMode(Module.IrisSafeHouse.JumpParam)
    Module.IrisSafeHouse.JumpParam = nil
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1809-1811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnLayerBinaryKeyReset].<upvalue:(*no name)>
IrisWorldEntr_truncated.OnLayerBinaryKeyReset = function(self)
  self:PlayWidgetAnim(self.WBP_Hal_SOL_Main_in)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1813-1827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnLobbyBannerDataLoaded]
IrisWorldEntr_truncated.OnLobbyBannerDataLoaded = function(self, lobbyBannerList)
  if not hasdestroy(self) and not self._bIsLoadingBanner then
    self._bIsLoadingBanner = true
    if lobbyBannerList and 0 < #lobbyBannerList and not hasdestroy(self._wtBannerBox) and not hasdestroy(self._wtBannerPanel) and not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      self._wtBannerBox:SelfHitTestInvisible()
      self._wtBannerPanel:SetInfo(lobbyBannerList)
    elseif not hasdestroy(self._wtBannerBox) then
      self._wtBannerBox:Collapsed()
    end
    self._bIsLoadingBanner = false
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1829-1859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnLobbyEntranceDataLoaded]
IrisWorldEntr_truncated.OnLobbyEntranceDataLoaded = function(self, lobbyEntranceList)
  if not hasdestroy(self) then
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1861-1865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_RecruitEnded]
IrisWorldEntr_truncated.RecruitEnded = function(self)
  if not Module.LobbyDisplay.IsInCustomTeam() then
    self:_HideAllName()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1867-1883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_ShowName]
IrisWorldEntr_truncated.ShowName = function(self)
  if Module.LobbyDisplay.IsInCustomTeam() then
    local displayCtrl = Module.LobbyDisplay
    local members = Server.TeamServer:GetMembers()
    logwarning("IrisWorldEntryMainPanel:membersNums", table.nums(members))
    for i, member in pairs(members) do
      local index = -1
      if member.PlayerID == Server.AccountServer:GetPlayerId() then
        index = 1
      else
        index = Server.TeamServer:FindSeat(member.PlayerID)
      end
      self._nameModeItems[index]:SelfHitTestInvisible()
    end
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1885-1891.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_HideAllName]
IrisWorldEntr_truncated.HideAllName = function(self)
  if self._nameModeItems then
    for index, teamModeItem in ipairs(self._nameModeItems) do
      teamModeItem:Collapsed()
    end
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1893-1896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnStartCameraMove]
IrisWorldEntr_truncated.OnStartCameraMove = function(self)
  self._startMoveCamera = true
  self:_HideAllName()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1898-1902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnEndCameraMove]
IrisWorldEntr_truncated.OnEndCameraMove = function(self)
  self._startMoveCamera = false
  self:_RefreshModelItemsPos()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1904-1906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnFacePopClosed]
IrisWorldEntr_truncated.OnFacePopClosed = function(self)
  Module.LobbyDisplay:OnFacePopClosed()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1908-1910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnFacePopJumped]
IrisWorldEntr_truncated.OnFacePopJumped = function(self)
  Module.LobbyDisplay:OnFacePopJumped()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1912-1919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnMainRoleLeft]
IrisWorldEntr_truncated.OnMainRoleLeft = function(self)
  Module.LobbyDisplay:OnMainRoleLeft()
  Module.LobbyDisplay:ClearPlayerModel(EMainFlowCtrlType.MainFlowCtrl_SOL)
  if not IsHD() then
    Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_SOL)
  end
  self:_RefreshModelItems()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1921-1923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnCharacterAnimPlayEnd]
IrisWorldEntr_truncated.OnCharacterAnimPlayEnd = function(self, slot)
  self:_RefreshModelItemsPosBySlot(slot)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1925-1983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_RefreshModelItemsPosBySlot]
IrisWorldEntr_truncated.RefreshModelItemsPosBySlot__L1925_1983 = function(self, index)
  if self._startMoveCamera and IsHD() then
    loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos _startMoveCamera = false")
    return
  end
  loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos")
  if self._nameModeItems == nil then
    loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos aborted no ModelItems!")
    return
  end
  loginfo("IrisWorldEntryMainPanel:#_nameModeItems", #self._nameModeItems)
  if Module.LobbyDisplay.IsInCustomTeam() then
    local playerLoc = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "GetCharacterLocationBySlot", index)
    local modelItem = self._nameModeItems[index]
    if modelItem ~= nil and playerLoc then
      modelItem:Visible()
      loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos", "index", index, "player loc:", playerLoc.X, playerLoc.Y, playerLoc.Z)
      local positionOffset = self.modelPositionOffset[index]
      playerLoc.X = playerLoc.X + positionOffset.X
      playerLoc.Y = playerLoc.Y + positionOffset.Y
      playerLoc.Z = playerLoc.Z + positionOffset.Z
      loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos", "index", index, "fixedLoc:", playerLoc.X, playerLoc.Y, playerLoc.Z)
      local loc = WorldSpace2WidgetSpace(playerLoc, self._wtNameModelPanel)
      if loc ~= nil then
        local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(modelItem)
        loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos", "index", index, "loc: ", loc.X, loc.Y)
        if slot then
          slot:SetPosition(loc)
        end
      end
    else
      loginfo("IrisWorldEntryMainPanel:_RefreshModelItemsPos item aborted")
    end
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 1985-1994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnFoldStatusChanged]
IrisWorldEntr_truncated.OnFoldStatusChanged = function(self)
  loginfo("IrisWorldEntryMainPanel:OnFoldStatusChanged")
  Timer.DelayCall(0.5, function()
    Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_SOL)
    self:_RefreshModelItems()
  end)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2000-2011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnReconnected]
IrisWorldEntr_truncated.OnReconnected = function(self)
  self:_OnRefreshCharacter()
  loginfo("IrisWorldEntryMainPanel:_OnReconnected")
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) then
    local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
    if curSubStage == ESubStage.MainFlowLobby then
      self:_OnRefreshCharacter()
    end
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2013-2016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnAnimSeqLoaded]
IrisWorldEntr_truncated.OnAnimSeqLoaded = function(self, SeqName)
  loginfo("IrisWorldEntryMainPanel:OnAnimSeqLoaded " .. SeqName)
  Module.LobbyDisplay:PlayMainFlowSeqByName(EMainFlowCtrlType.MainFlowCtrl_SOL, SeqName)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2019-2095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_EnableGamepadFeature]
IrisWorldEntr_truncated.EnableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if not self._OnNotifyInputTypeChangedHandle then
    if not self._OnPreviousPageOfCarouselHandle then
      self._OnPreviousPageOfCarouselHandle = self:AddInputActionBinding("Common_RightStickLeft_Gamepad", EInputEvent.IE_Pressed, self._OnSwitchPreviousPageOfCarousel, self, EDisplayInputActionPriority.UI_Stack)
    end
    if not self._OnNextPageOfCarouselHandle then
      self._OnNextPageOfCarouselHandle = self:AddInputActionBinding("Common_RightStickRight_Gamepad", EInputEvent.IE_Pressed, self._OnSwitchNextPageOfCarousel, self, EDisplayInputActionPriority.UI_Stack)
    end
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
  end
  self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
  if self._wtPrepareRegion then
    if not self._OpenGearSetup then
      self._OpenGearSetup = self:AddInputActionBinding("OpenGearSetup_Gamepad", EInputEvent.IE_Pressed, self._wtPrepareRegion._OnLoadbtnCicked, self._wtPrepareRegion, EDisplayInputActionPriority.UI_Stack)
      self._wtPrepareRegion:SetLongPressForKeyIcon("OpenGearSetup_Gamepad")
    end
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "HallChatEnter",
      func = self._OnChatBtnClick,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "Enter3DSafeHouse_Gamepad",
      func = self._wtPrepareRegion._OnEnter3DSafeHouseClick,
      caller = self._wtPrepareRegion,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.CommonBar:SetBottomBarInputSummaryList(summaryList, false)
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2097-2126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_DisableGamepadFeature]
IrisWorldEntr_truncated.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  if self._OpenGearSetup then
    self:RemoveInputActionBinding(self._OpenGearSetup)
    self._OpenGearSetup = nil
    if self._wtPrepareRegion then
      self._wtPrepareRegion:RemoveLongPressForKeyIcon()
    end
  end
  if self._OnPreviousPageOfCarouselHandle then
    self:RemoveInputActionBinding(self._OnPreviousPageOfCarouselHandle)
    self._OnPreviousPageOfCarouselHandle = nil
  end
  if self._OnNextPageOfCarouselHandle then
    self:RemoveInputActionBinding(self._OnNextPageOfCarouselHandle)
    self._OnNextPageOfCarouselHandle = nil
  end
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2128-2141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_ShowSideBar]
IrisWorldEntr_truncated.ShowSideBar = function(self)
  if not IsHD() then
    return
  end
  Module.CommonBar:SetSideBar(self._MainTabInputSummaryV2_SideBar)
  Module.CommonBar:SetIsSideBarVisible(true)
  Module.CommonBar:SetSideBarNavGroup(self._navMgr)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2143-2152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_HideSideBar]
IrisWorldEntr_truncated.HideSideBar = function(self)
  if not IsHD() then
    return
  end
  Module.CommonBar:SetIsSideBarVisible(false)
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2154-2196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_HandleInputTypeChanged]
IrisWorldEntr_truncated.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType == EGPInputType.Gamepad then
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
    loginfo("IrisWorldEntryMainPanel:_HandleInputTypeChanged  Gamepad")
    self:_ShowSideBar()
    if self:IsInShowBeginState() then
      Module.CommonBar:RegStackUIInputSummaryV2(self, {})
    else
      Module.CommonBar:SetBottomBarInputSummaryListV2({})
    end
  else
    self:_HideSideBar()
    loginfo("IrisWorldEntryMainPanel:_HandleInputTypeChanged  _MainTabInputSummaryV2")
    if self:IsInShowBeginState() then
      Module.CommonBar:RegStackUIInputSummaryV2(self, self._MainTabInputSummaryV2)
    else
      Module.CommonBar:SetBottomBarInputSummaryListV2(self._MainTabInputSummaryV2)
    end
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2198-2569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_InitMainTabInputSummaryV2]
IrisWorldEntr_truncated.InitMainTabInputSummaryV2 = function(self, mainTabInputSummariesList, bIsSideBar)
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
          LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyChat)
        else
          LogAnalysisTool.SignButtonClicked(10030027)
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
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyCollection)
      else
        LogAnalysisTool.SignButtonClicked(10030008)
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
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyMarket)
      else
        LogAnalysisTool.SignButtonClicked(10030022)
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
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyStore)
      else
        LogAnalysisTool.SignButtonClicked(10030029)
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
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyBattlePass)
      else
        LogAnalysisTool.SignButtonClicked(10030028)
      end
      Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain, Module.BattlePass.Field.eBPOriginType.SOL)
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
  table.insert(mainTabInputSummariesList, {
    actionName = "OpenActivity",
    func = function()
      if Facade.UIManager:CheckAnyBlockUIIsLoading() then
        return
      end
      if DFHD_LUA == 0 then
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyActivity)
      else
        LogAnalysisTool.SignButtonClicked(10030030)
      end
      Module.Activity:ShowActivityPanel()
    end,
    iconID = "IconActivity",
    reddot = {
      {
        obType = EReddotTrieObserverType.Activity,
        key = Module.Activity.Field:IsFilterByModeOn() and ActivityRedDotLogic.KeyForMode(EArmedForceMode.SOL) or ActivityRedDotLogic.KeyForRoot(),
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
  if IsBuildRegionCN() then
    table.insert(mainTabInputSummariesList, {
      actionName = "OpenEsports",
      func = function()
        if Facade.UIManager:CheckAnyBlockUIIsLoading() then
          return
        end
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.EsportsIrisWorldEntry)
        Module.Esports:ShowEsportsUI()
      end,
      iconID = "IconEsports",
      tipsHideKeyIcon = true,
      lockData = {
        firstLockID = SwitchSystemID.SwitchSyetemShopTournament,
        secondLockID = SwitchModuleID.ModuleShopTournament
      },
      reddot = {
        {
          obType = EReddotTrieObserverType.Esports,
          key = "LobbyEntryEntered",
          reddotStyle = {
            reddotType = EReddotType.Normal
          }
        }
      }
    })
  end
  if REGION_OVERSEAS and not IsConsole() then
    table.insert(mainTabInputSummariesList, {
      actionName = "H5LiveRadio",
      func = function()
        if Facade.UIManager:CheckAnyBlockUIIsLoading() then
          return
        end
        Module.LiveRadio:OnOpenUrl()
      end,
      iconID = "IconH5LiveRadio",
      displayData = {
        fcontrolFunc = function()
          return Module.LiveRadio:GetIsH5ShowEntrance()
        end,
        updateEvt = Module.LiveRadio.Config.evtH5LiveRadioRefresh
      },
      reddot = {
        {
          obType = EReddotTrieObserverType.H5LiveRadio,
          key = "H5LiveRadioMsg",
          reddotStyle = {
            reddotType = EReddotType.Normal
          }
        }
      }
    })
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2571-2576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnSwitchPreviousPageOfCarousel]
IrisWorldEntr_truncated.OnSwitchPreviousPageOfCarousel = function(self)
  if not IsHD() then
    return
  end
  self._wtBannerPanel._wtCarouseView:PreviousPage()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2577-2582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnSwitchNextPageOfCarousel]
IrisWorldEntr_truncated.OnSwitchNextPageOfCarousel = function(self)
  if not IsHD() then
    return
  end
  self._wtBannerPanel._wtCarouseView:NextPage()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2583-2589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnRefreshLobby]
IrisWorldEntr_truncated.OnRefreshLobby = function(self)
  local curSubStage = Facade.GameFlowManager:GetCurrentSubStage()
  if curSubStage == ESubStage.MainFlowLobby then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.MainFlowLobby, "SetDisplayType", "Lobby_None")
    Module.LobbyDisplay:SwitchMainFlow(EMainFlowCtrlType.MainFlowCtrl_SOL)
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2592-2602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:CheckShowSOLChallengeSignUpTip]
IrisWorldEntr_truncated.CheckShowSOLChallengeSignUpTip = function(self)
  local bNeedPop, bNeedClockPop = Module.SandBoxMap:CheckNeedShowSOLChallengeSignUpTip()
  if bNeedPop then
    self:ReleaseSOLChallengeSignUpTipHandler()
    Module.SandBoxMap:ShowSOLChallengeSignUpTip()
  elseif not bNeedClockPop then
    self:ReleaseSOLChallengeSignUpTipHandler()
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2604-2609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:ReleaseSOLChallengeSignUpTipHandler]
IrisWorldEntr_truncated.ReleaseSOLChallengeSignUpTipHandler = function(self)
  if self._showSOLChallengeSignUpTipHandler then
    self._showSOLChallengeSignUpTipHandler:Release()
    self._showSOLChallengeSignUpTipHandler = nil
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2613-2619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_StartH5LiveContestInfoPolling]
IrisWorldEntr_truncated.StartH5LiveContestInfoPolling = function(self)
  self:_StopH5LiveContestInfoPolling()
  Server.LiveRadioServer:ReqH5LiveGetContestInfo()
  self._h5LivePollingTimer = Timer:NewIns(Server.LiveRadioServer.PollingInterval, 0)
  self._h5LivePollingTimer:AddListener(self._OnH5LivePollingTick, self)
  self._h5LivePollingTimer:Start()
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2622-2627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_StopH5LiveContestInfoPolling]
IrisWorldEntr_truncated.StopH5LiveContestInfoPolling = function(self)
  if self._h5LivePollingTimer then
    self._h5LivePollingTimer:Release()
    self._h5LivePollingTimer = nil
  end
end

-- Original source @IrisWorldEntryMainPanel.lua, lines 2630-2632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnH5LivePollingTick]
IrisWorldEntr_truncated.OnH5LivePollingTick = function(self)
  Server.LiveRadioServer:ReqH5LiveGetContestInfo(true)
end

return IrisWorldEntr_truncated
