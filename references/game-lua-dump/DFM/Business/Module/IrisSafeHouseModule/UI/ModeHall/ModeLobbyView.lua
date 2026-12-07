-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView
-- Debug sources: @ModeLobbyView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModeLobbyView = {}

-- Original source @ModeLobbyView.lua, lines 10-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnBlackHawkBtnClicked].<upvalue:_ReportFriendPlayingClickIfNeeded>
ModeLobbyView.OnBlackHawkBtnClicked = function(btn, gameMode)
  if not REGION_OVERSEAS then
    return
  end
  if not btn or not btn.GetFriendPlayingCount then
    return
  end
  local count = btn:GetFriendPlayingCount()
  if count <= 0 then
    return
  end
  local ids = btn.GetFriendPlayingIds and btn:GetFriendPlayingIds() or {}
  local ok, Tracker = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS")
  if ok and Tracker and Tracker.ReportFriendPlayingClicked then
    Tracker.ReportFriendPlayingClicked(gameMode, count, ids[1] or 0, gameMode)
  end
end

-- Original source @ModeLobbyView.lua, lines 55-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:Ctor]
ModeLobbyView.Ctor = function(self)
  local ESwitchMode = Module.GameMode.Config.ESwitchMode
  local btns = {
    self:Wnd("WBP_ModeHall_BigItem", ModeHallBigItem),
    self:Wnd("WBP_ModeHall_BigItem_1", ModeHallBigItem)
  }
  btns[1]:SetPos(1)
  btns[2]:SetPos(2)
  self._wtIrisWorldBtn = btns[1]
  self._wtBattleFieldBtn = btns[2]
  local RecomMode = Module.LitePackage:GetModeRecommendation()
  if RecomMode == "MP" then
    self._wtIrisWorldBtn = btns[2]
    self._wtBattleFieldBtn = btns[1]
  end
  local selectMode = Facade.ConfigManager:GetUserInt("LobbySelectedMode", -1)
  if selectMode == -1 then
    if RecomMode == "SOL" then
      Facade.ConfigManager:SetUserInt("LobbySelectedMode", MatchGameMode.WorldGameMode)
    elseif RecomMode == "MP" then
      Facade.ConfigManager:SetUserInt("LobbySelectedMode", MatchGameMode.TDMGameMode)
    end
  end
  if DFHD_LUA == 0 then
    self._wtBattleFieldBtn:SetClickEvent(self.OnBattleFieldBtnClicked, self)
  else
    self._wtBattleFieldBtn:SetClickEvent(self.OnPlayBtnClicked, self, false, true)
  end
  self._wtBattleFieldBtn:SetTitleImage(Module.IrisSafeHouse.Config.ModeBtnTitleIcon[MatchGameMode.TDMGameMode])
  self._wtBattleFieldBtn:SetIsMP(true)
  if DFHD_LUA == 0 then
    self._wtIrisWorldBtn:SetClickEvent(self.OnIrisWorldBtnClicked, self)
  else
    self._wtIrisWorldBtn:SetClickEvent(self.OnIrisWorldBtnClicked, self)
  end
  self._wtIrisWorldBtn:SetTitleImage(Module.IrisSafeHouse.Config.ModeBtnTitleIcon[MatchGameMode.WorldGameMode])
  self._wtIrisWorldBtn:SetIsMP(false)
  self._wtBlackHawkModePanel = self:Wnd("DFVerticalBox_0", UIWidgetBase)
  self._wtBlackHawkBtn = self:Wnd("WBP_ModeHall_SmallItem", ModeHallSmallItem)
  self._wtBlackHawkBtn:SetPos(3)
  if DFHD_LUA == 0 then
    self._wtBlackHawkBtn:SetClickEvent(self.OnBlackHawkBtnClicked, self)
    self._wtBlackHawkBtn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtBlackHawkBtn:SetClickEvent(self.OnBlackHawkBtnClicked, self)
    self._wtBlackHawkBtn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  self._mediaImage = self:Wnd("Image_76", UIMediaImage)
  self._wtBgImage = self:Wnd("DFImage_Bg", UIImage)
  self._wtCodeHotFixTxt = self:Wnd("CodeHotFixTxt", UITextBlock)
  self._wtCodeHotFixTxt:SelfHitTestInvisible()
  self._wtActivityModePanel = self:Wnd("DFVerticalBox_1", UIWidgetBase)
  self._wtActivityModeScrollBox = self:Wnd("DFScrollBox_1", UIScrollBox)
  self._wtActivityModeScrollBox:Event("OnUserScrolled", self._onActivityScrollBoxScrolled, self)
  local padding = clone(self._wtActivityModeScrollBox.ContentPadding)
  if IsHD() and IsBuildRegionCN() then
    padding.Right = 32
    self._wtActivityModeScrollBox.ContentPadding = padding
  else
    padding.Right = 16
    self._wtActivityModeScrollBox.ContentPadding = padding
  end
  self._itemPadding = self._wtActivityModeScrollBox.ContentPadding.Right + self._wtActivityModeScrollBox.ContentPadding.Left
  self._wtPlayBtn = self:Wnd("wtCommonButtonV1S1", DFCommonButtonOnly)
  self._wtPlayBtn:Event("OnClicked", self.OnPlayBtnClicked, self, false, true)
  if DFHD_LUA == 1 then
    self._wtPlayBtn:Collapsed()
  end
  self._wtCommonDownloadBtn = self:Wnd("WBP_Common_DownloadButton", CommonDownloadBtn)
  self._wtPlayerHeadIcon = self:Wnd("WBP_CommonHeadIcon", CommonHeadIcon)
  if self._wtPlayerHeadIcon then
    self._wtPlayerHeadIcon:Collapsed()
  end
  self._wtSettingBtn = self:Wnd("Button", UIButton)
  self._wtSettingBtn:Event("OnClicked", self.OnSettingBtnClicked, self)
  if IsHD() then
    self._wtSettingBtnIcon = self:Wnd("KeyIcon", HDKeyIconBox)
  end
  self._wtDFHorizontalBox = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._wtDFHorizontalBox_1 = self:Wnd("DFHorizontalBox_1", UIWidgetBase)
  self._wtSwitchBtn = self:Wnd("DFButton_75", UIButton)
  if _WITH_EDITOR == 1 and not CloseModuleType.bIsCloseLiteLobby then
    self._wtSwitchBtn:Visible()
    self._wtSwitchBtn:Event("OnClicked", function()
      self._selectedIndex = 1
      Module.Hall:SetEnabledHallModule(true)
      Module.BattlefieldEntry:SetEnableNewHallModule(false)
      self:OnPlayBtnClicked(true)
    end, self)
  else
    self._wtSwitchBtn:Collapsed()
  end
  self._unlockStatusLoaded = false
  self._selectedIndex = -1
  if DFHD_LUA == 1 then
    Module.CommonBar:RegStackUIHideBar(self)
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary)
  else
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  end
  Module.CommonBar:RegStackUITopBarTitle(self, NSLOCTEXT("IrisSafeHouseModule", "ModeHallView", "特勤处"))
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self._OnStackUIChanged, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
  LiteDownloadManager:Init()
  self._bIsIrisWorldUnlocked = false
  self._bIsBattleFieldUnlocked = false
  self._selectModeMaxCount = 1
  self._SOLModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  self._MPModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
  self._bSOLNeedDownload = false
  self._bMPNeedDownload = false
  self._activityModeData = {}
  self._gameModeData = {}
  self._scrollOffset = 0
  if IsHD() then
    self._wtTabSummary = self:Wnd("WBP_TopBarHD_InputSummary", InputSummaryItemHD)
  end
  self._bRelayConnect = false
  Server.StoreServer:FetchServerData()
  self:InitActivityModeData()
end

-- Original source @ModeLobbyView.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnRegisterFinish]
ModeLobbyView.OnRegisterFinish = function(self)
  self:PlayAnimation(self.WBP_ModeHall_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @ModeLobbyView.lua, lines 233-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnShowBegin]
ModeLobbyView.OnShowBegin = function(self)
  local openid = Server.SDKInfoServer:GetOpenIdStr()
  GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.ModeHall_EnterModeHall, openid, true, "")
  GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.StepEnd, openid, true, "")
  self:PlayAnimation(self.WBP_ModeHall_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:BindBackAction(self._OnQuitBtnClicked, self)
  if IsHD() then
    self._wtTabSummary:SetData("Select", nil)
    self._wtTabSummary:SelfHitTestInvisible()
  elseif self._wtTabSummary then
    self._wtTabSummary:Collapsed()
  end
end

-- Original source @ModeLobbyView.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnHideBegin]
ModeLobbyView.OnHideBegin = function(self)
  self:UnBindBackAction()
end

-- Original source @ModeLobbyView.lua, lines 256-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_OnQuitBtnClicked]
ModeLobbyView.OnQuitBtnClicked = function(self)
  logwarning("[ Platform Input - 多平台 esc|androidback ] ModeLobbyView:_OnQuitBtnClicked()")
  Module.CommonBar:FlowBackQuitGame()
end

-- Original source @ModeLobbyView.lua, lines 262-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_OnStackUIChanged]
ModeLobbyView.OnStackUIChanged = function(self)
  self:UpdateVisibility()
end

-- Original source @ModeLobbyView.lua, lines 266-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:UpdateVisibility]
ModeLobbyView.UpdateVisibility = function(self)
  local curStackCount = Facade.UIManager:GetStackUICount()
  if 0 < curStackCount then
    self:SetVisibility(ESlateVisibility.Collapsed)
  else
    self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    if IsHD() and self._wtNavGroup then
      self:_TryRestoreNavFocus()
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 281-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnOpen]
ModeLobbyView.OnOpen = function(self)
  Facade.UIManager:CommitTransition(false)
  self:RefreshNormalModeText()
  local hotUpdateVersion = tostring(UGameVersionUtils.GetVersion()) .. "." .. tostring(LuaSubsystem:GetMoLiVersion())
  local versionApp = UGameVersionUtils.GetVersion()
  local versionRes = UGameVersionUtils.GetResVersion()
  self._wtCodeHotFixTxt:SetText(string.format(Module.Login.Config.Loc.Version, versionApp, versionRes, hotUpdateVersion))
  LuaSubsystem:ReportMoLiVer2GPM()
  local latTimespan = LogAnalysisTool.GetModeHallTimespan()
  local curTimespan = Facade.ClockManager:GetLocalTimestamp()
  if latTimespan ~= 0 then
    LogAnalysisTool.DoSendModeHallLog(curTimespan)
    LogAnalysisTool.SetModeHallTimespan(curTimespan)
  else
    LogAnalysisTool.SetModeHallTimespan(curTimespan)
  end
  Module.CommonBar:ShowTopBar()
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  if DFHD_LUA == 1 then
    Module.CommonBar:ShowBottomBar()
  end
  if not VersionUtil.IsShipping() then
    Module.GM:OpenGMButtonPanel()
  end
  if Module.Login:GetTestAutoLoginMatch() then
    self._selectedIndex = 2
    self:OnPlayBtnClicked()
  end
  Module.Hall:SetEnabledHallModule(false)
  Module.BattlefieldEntry:SetEnableNewHallModule(true)
  LiteDownloadManager:ResetAllDownloadedQuestIDs()
  Server.ActivityServer:InitActivityInfo(nil, nil, function(isBool)
    if isBool then
      local list = Server.ActivityServer:GetSubscribeEventIds()
      for index, eventId in ipairs(list or {}) do
        Module.Activity:CheckSubscribe(eventId)
      end
    end
  end)
  Module.GCloudSDK:LuaReportLoginEvent({
    Login = "EnterModeHall"
  })
  self:AddLuaEvent(Server.TeamServer.Events.evtOnSteamAutoLogin, self.OnSteamAutoLogin, self)
  if rawget(Server, "ModuleSwitcherServer") then
    self:AddLuaEvent(Server.ModuleSwitcherServer.Events.evtModuleSwitcherUpdated, self._ModuleUnlockDataLoaded, self)
  end
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtMoudleUnlockDataLoaded, self._ModuleUnlockDataLoaded, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self._ShowModuleNtf, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtRefreshRoleInfoTab, self.SetPlayerInfo, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtRefreshRoleInfoPanel, self.SetPlayerInfo, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtOnCultureChanged, self._OnCultureChanged, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtOnMapBoardInfoUpdated, self._OnModeUpdate, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtOnTDMMapBoardInfoUpdated, self._OnModeUpdate, self)
  if DFHD_LUA == 1 then
    self:AddLuaEvent(Module.IrisSafeHouse.Config.evtSelectMode, self.OnModeBtnHovered, self)
  else
  end
  Module.FacePop:CheckAndShowFacePop()
  self:RefreshActivityModeItem()
  self:_RefreshModeBtnStatus()
  if LiteDownloadManager:IsSupportLitePackage() then
    LiteDownloadManager:CheckAndDeleteNextLoginSetCombinedPaks()
    LiteDownloadManager:AddNetWorkControlEvent()
  end
  if IsHD() then
    self:_EnableGamepadFeature(true)
  end
  if IsPS5Family() then
    local DFMInitialChunkManager = UDFMInitialChunkManager.Get(GetWorld())
    if DFMInitialChunkManager then
      DFMInitialChunkManager.OnPlatformChunksDownloadCompleteDelegate:Add(self._OnPlatformChunksDownloadFinished, self)
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 379-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:InitActivityModeData].<upvalue:trunkInit>
ModeLobbyView.InitActivityModeData = function(self)
  local gameConfig = Facade.TableManager:GetTable("ModeHallGameConfig")
  self._gameModeData = {}
  self._activityModeData = {}
  for key, value in pairs(gameConfig) do
    loginfo("[ModeLobbyView] InitActivityModeData", value.IsActivityMode, value.IsActivityOpen, value.MatchModeID, value.IsBossMode)
    if value.IsActivityMode then
      if value.IsActivityOpen then
        local gameMode = Module.GameMode:GetGameModeByMatchModeId(value.MatchModeID)
        if gameMode == MatchGameMode.WorldGameMode then
          local gameRule = Module.GameMode:GetGameRuleByMatchModeId(value.MatchModeID)
          if gameRule == MatchGameRule.ArenaGameRule then
            if Server.GameModeServer:CheckArenaIsNotLockByTime() then
              table.insert(self._activityModeData, value)
            else
              logerror("[ModeLobbyView] InitActivityModeData CheckArenaIsNotLockByTime false", value.MatchModeID)
            end
          elseif gameRule == MatchGameRule.SOLChallengeRule then
            if Server.LobbySOLChallengeServer:IsChallengeModeOpen() then
              table.insert(self._activityModeData, value)
            else
              logerror("[ModeLobbyView] InitActivityModeData IsChallengeModeOpen false", value.MatchModeID)
            end
          elseif gameRule == MatchGameRule.PeakRanksGameRule then
            if Server.GameModeServer:CheckHasPeakRankMode() then
              table.insert(self._activityModeData, value)
            else
              logerror("[ModeLobbyView] InitActivityModeData CheckHasPeakRankMode false", value.MatchModeID)
            end
          elseif gameRule == MatchGameRule.SOLGameRule then
            if Module.GameMode:CheckMatchModeIDIsNight(value.MatchModeID) then
              if Server.GameModeServer:CheckHasNightMode() then
                table.insert(self._activityModeData, value)
              else
                logerror("[ModeLobbyView] InitActivityModeData CheckHasNightMode nil", value.MatchModeID)
              end
            elseif Module.GameMode:CheckMatchModeIDIsFlood(value.MatchModeID) then
              if Server.GameModeServer:CheckHasFloodMode() then
                table.insert(self._activityModeData, value)
              else
                logerror("[ModeLobbyView] InitActivityModeData CheckHasFloodMode nil", value.MatchModeID)
              end
            elseif Server.GameModeServer:CheckMatchModeIdIsPoisonMode(value.MatchModeID) then
              if Server.GameModeServer:CheckHasPoisonMode() then
                table.insert(self._activityModeData, value)
              else
                logerror("[ModeLobbyView] InitActivityModeData CheckHasPoisonMode nil", value.MatchModeID)
              end
            elseif value.IsBossMode then
              if Server.GameModeServer:CheckHasBossMode() and Server.GameModeServer:CheckMatchModeIdIsBossMode(value.MatchModeID) then
                table.insert(self._activityModeData, value)
              else
                logerror("[ModeLobbyView] InitActivityModeData CheckHasBossMode nil", value.MatchModeID)
              end
            else
              table.insert(self._activityModeData, value)
            end
          elseif gameRule == MatchGameRule.RaidGameRule or gameRule == MatchGameRule.PVERaidGameRule then
            if Server.GameModeServer:CheckHasRaidMode() then
              table.insert(self._activityModeData, value)
            else
              logerror("[ModeLobbyView] InitActivityModeData CheckHasRaidMode nil", value.MatchModeID)
            end
          else
            table.insert(self._activityModeData, value)
          end
        else
          local data = Server.GameModeServer:GetTDMMapInGroup(value.MatchModeID)
          if not table.isempty(data) then
            table.insert(self._activityModeData, value)
          else
            logerror("[ModeLobbyView] InitActivityModeData GetTDMMapInGroup nil", value.MatchModeID)
          end
        end
      end
    else
      self._gameModeData[value.MatchModeID] = value
    end
  end
  if #self._activityModeData == 0 then
    self._wtActivityModePanel:Hidden()
    if self._bRelayConnect then
      self._relayHandler = Timer.DelayCall(5, self._OnRelayConnected, self)
      self._bRelayConnect = false
    end
  else
    self._wtActivityModePanel:SelfHitTestInvisible()
  end
  if #self._activityModeData > 1 then
    local function comp(a, b)
      return a.ActivityPriority < b.ActivityPriority
    end
    
    table.sort(self._activityModeData, comp)
  end
  self:SetNormalModeData()
end

-- Original source @ModeLobbyView.lua, lines 477-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_onActivityScrollBoxScrolled]
ModeLobbyView.onActivityScrollBoxScrolled = function(self, scrolledOffset)
  loginfo("[ModeLobbyView] activity on scolled", scrolledOffset)
  if scrolledOffset >= self._scrollOffset then
    if not self._itemSize then
      local itemIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.ModeHallSmallItem, 1)
      local item = getfromweak(itemIns)
      if item then
        local itemgeo = item:GetCachedGeometry()
        if not self._itemSize and itemgeo.Size.X > 0 then
          self._itemSize = itemgeo.Size.X
          self._itemSizeWithPadding = self._itemSize + self._itemPadding
          self._totalLength = self._itemSizeWithPadding * self:OnGetActivityModeItemCount()
          local geo = self._wtActivityModeScrollBox:GetCachedGeometry()
          if geo.Size.X > 0 then
            self._scrollLength = geo.Size.X
          end
          loginfo("[ModeLobbyView] activity scrollBox length", self._totalLength, self._scrollLength)
        else
          logerror("[ModeLobbyView] get activity item geo failed on scolled")
          return
        end
      else
        logerror("[ModeLobbyView] get activity item failed on scolled")
        return
      end
    end
    local count = math.floor((scrolledOffset + self._scrollLength) / self._itemSizeWithPadding)
    local delta = scrolledOffset + self._scrollLength - count * self._itemSizeWithPadding
    if delta - self._wtActivityModeScrollBox.ContentPadding.Left >= self._itemSize * 0.5 then
      count = count + 1
    end
    loginfo("[ModeLobbyView] activity scrollBox exposure count", count)
    if 0 < count then
      for i = 1, count do
        local itemIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.ModeHallSmallItem, i)
        local item = getfromweak(itemIns)
        if item then
          LogAnalysisTool.SetModeHallExposureMode(item:GetPos(), item:GetModeName())
        else
          logerror("[ModeLobbyView] get activity item failed on exposure", i)
        end
      end
    end
  end
  self._scrollOffset = scrolledOffset
end

-- Original source @ModeLobbyView.lua, lines 525-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:GetModeByID]
ModeLobbyView.GetModeByID = function(self, id)
  for key, value in pairs(self._gameModeData) do
    if value.ID == id then
      return value
    end
  end
  for key, value in pairs(self._activityModeData) do
    if value.ID == id then
      return value
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 539-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:RefreshNormalModeText]
ModeLobbyView.RefreshNormalModeText = function(self)
  self._wtBattleFieldBtn:RefreshText()
  self._wtIrisWorldBtn:RefreshText()
  self._wtBlackHawkBtn:RefreshText()
end

-- Original source @ModeLobbyView.lua, lines 545-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:SetNormalModeData]
ModeLobbyView.SetNormalModeData = function(self)
  self._wtBattleFieldBtn:SetData(self._gameModeData[MatchGameMode.TDMGameMode])
  self._wtIrisWorldBtn:SetData(self._gameModeData[MatchGameMode.WorldGameMode])
  self._wtBlackHawkBtn:SetData(self._gameModeData[MatchGameMode.BlackHawkDown])
end

-- Original source @ModeLobbyView.lua, lines 551-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnGetActivityModeItemCount]
ModeLobbyView.OnGetActivityModeItemCount = function(self)
  local count = #self._activityModeData
  return count
end

-- Original source @ModeLobbyView.lua, lines 556-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnActivityModeItemClicked].<upvalue:trunkActivityClick>
ModeLobbyView.OnActivityModeItemClicked = function(self, index)
  if REGION_OVERSEAS then
    local cnt = self:OnGetActivityModeItemCount()
    for i = 1, cnt do
      local itemIns = Facade.UIManager:GetSubUI(self, UIName2ID.ModeHallSmallItem, i)
      itemIns = getfromweak(itemIns)
      if itemIns and itemIns.CheckIsSameByID and itemIns:CheckIsSameByID(index) then
        local matchModeID = itemIns.GetMatchModeID and itemIns:GetMatchModeID() or 0
        _ReportFriendPlayingClickIfNeeded(itemIns, matchModeID)
        break
      end
    end
  end
  if IsHD() then
    self:OnPlayBtnClicked(false, false)
  else
    if self._selectedIndex == index then
      return
    end
    self:RefreshBtnState(index, true)
    self:CheckResourceNeedDownload()
  end
end

-- Original source @ModeLobbyView.lua, lines 582-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:RefreshActivityModeItem].<upvalue:trunkRefresh>
ModeLobbyView.RefreshActivityModeItem = function(self)
  self._itemSize = nil
  Facade.UIManager:RemoveSubUIByParent(self, self._wtActivityModeScrollBox)
  local count = self:OnGetActivityModeItemCount()
  if 0 < count then
    for i = 1, count do
      local itemIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.ModeHallSmallItem, self._wtActivityModeScrollBox, i)
      itemIns = getfromweak(itemIns)
      if itemIns then
        itemIns:SetPos(i + 3)
        itemIns:SetData(self._activityModeData[i])
        itemIns:SetClickEvent(self.OnActivityModeItemClicked, self, self._activityModeData[i].ID)
        itemIns:RefreshLockState()
        local itemgeo = itemIns:GetCachedGeometry()
        if not self._itemSize and 0 < itemgeo.Size.X then
          self._itemSize = itemgeo.Size.X
          self._itemSizeWithPadding = self._itemSize + self._itemPadding
          self._totalLength = self._itemSizeWithPadding * self:OnGetActivityModeItemCount()
          if not self._scrollLength then
            local geo = self._wtActivityModeScrollBox:GetCachedGeometry()
            if 0 < geo.Size.X then
              self._scrollLength = geo.Size.X
            end
          end
          loginfo("[ModeLobbyView] refresh activity scrollBox length", self._totalLength, self._scrollLength)
        end
      end
    end
    if self._hScrollTimer then
      Timer.CancelDelay(self._hScrollTimer)
      self._hScrollTimer = nil
    end
    self._hScrollTimer = Timer.DelayCall(0.1, self._onActivityScrollBoxScrolled, self, 0)
  end
  self:RefreshFriendPlayingData()
end

-- Original source @ModeLobbyView.lua, lines 636-721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:RefreshFriendPlayingData]
ModeLobbyView.RefreshFriendPlayingData = function(self)
  if IsBuildRegionCN() then
    return
  end
  if not Server.ModeHallServer or not Server.ModeHallServer.GetFriendPlayingList then
    return
  end
  if Server.ModeHallServer.IsModeDataFetched and not Server.ModeHallServer:IsModeDataFetched() and Server.ModeHallServer.WaitModeDataReady then
    local weakSelf = self
    Server.ModeHallServer:WaitModeDataReady(function(bSuccess)
      if bSuccess and isvalid(weakSelf) then
        weakSelf:RefreshFriendPlayingData()
      end
    end)
    return
  end
  local list = Server.ModeHallServer:GetFriendPlayingList() or {}
  local lobbyByGameMode = {}
  local activityByModeID = {}
  for _, item in ipairs(list) do
    if item and item.game_mode then
      local clientModeId = item.client_mode_id or 0
      local container, key
      if clientModeId == 0 then
        container, key = lobbyByGameMode, item.game_mode
      else
        container, key = activityByModeID, clientModeId
      end
      if not container[key] then
        container[key] = {
          total = 0,
          ids = {}
        }
      end
      local entry = container[key]
      if item.display_count and item.display_count > entry.total then
        entry.total = item.display_count
      end
      if item.sample_friend_id and 0 < item.sample_friend_id then
        table.insert(entry.ids, item.sample_friend_id)
      end
    end
  end

  local function _Apply(btn, entry)
    if not btn or not btn.SetFriendPlayingData then
      return
    end
    if entry then
      btn:SetFriendPlayingData(entry.total, entry.ids)
    else
      btn:SetFriendPlayingData(0, {})
    end
  end

  _Apply(self._wtBattleFieldBtn, lobbyByGameMode[MatchGameMode.TDMGameMode])
  _Apply(self._wtIrisWorldBtn, lobbyByGameMode[MatchGameMode.WorldGameMode])
  _Apply(self._wtBlackHawkBtn, lobbyByGameMode[MatchGameMode.BlackHawkDown])
  local count = self:OnGetActivityModeItemCount()
  for i = 1, count do
    local itemIns = Facade.UIManager:GetSubUI(self, UIName2ID.ModeHallSmallItem, i)
    itemIns = getfromweak(itemIns)
    if itemIns then
      local data = self._activityModeData[i]
      local entry = data and activityByModeID[data.MatchModeID] or nil
      _Apply(itemIns, entry)
    end
  end
  local ok, Tracker = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS")
  if ok and Tracker and Tracker.ReportFriendPlayingExposure then
    for gameMode, entry in pairs(lobbyByGameMode) do
      if entry.total > 0 then
        Tracker.ReportFriendPlayingExposure(gameMode, entry.total, entry.ids[1] or 0, gameMode)
      end
    end
    for clientModeId, entry in pairs(activityByModeID) do
      if entry.total > 0 then
        Tracker.ReportFriendPlayingExposure(clientModeId, entry.total, entry.ids[1] or 0)
      end
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 724-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_OnCultureChanged].<upvalue:trunkCulture>
ModeLobbyView.OnCultureChanged = function(self)
  self:RefreshNormalModeText()
  local count = self:OnGetActivityModeItemCount()
  if 0 < count then
    for i = 1, count do
      local itemIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.ModeHallSmallItem, i)
      itemIns = getfromweak(itemIns)
      if itemIns then
        itemIns:RefreshText()
      end
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 738-746.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnCommonDownloadFinished]
ModeLobbyView.OnCommonDownloadFinished = function(self, moduleName)
  loginfo("[ModeLobbyView] OnCommonDownloadFinished:", moduleName)
  if moduleName == self._SOLModuleName then
    Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(config.Loc.ResourceDownloadFinished, config.Loc.IrisModeTitle))
  elseif moduleName == self._MPModuleName then
    Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(config.Loc.ResourceDownloadFinished, config.Loc.BFModeTitle))
  end
  self:CheckResourceNeedDownload()
end

-- Original source @ModeLobbyView.lua, lines 748-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:CheckResourceNeedDownload].<upvalue:trunkCheckDownload>
ModeLobbyView.CheckResourceNeedDownload = function(self)
  if LiteDownloadManager:IsSupportLitePackage() then
    local bSOLNeedDownload = self._wtCommonDownloadBtn:CheckNeedDownload(self._SOLModuleName, config.Loc.IrisModeTitle)
    if self._bSOLNeedDownload and not bSOLNeedDownload then
      self:OnCommonDownloadFinished(self._SOLModuleName)
    end
    self._bSOLNeedDownload = bSOLNeedDownload
    self._wtIrisWorldBtn:SetNeedDownload(self._bSOLNeedDownload)
    self._wtIrisWorldBtn:SetDownloading(self._wtCommonDownloadBtn:GetIsDownloading(self._SOLModuleName))
    local bMPNeedDownload = self._wtCommonDownloadBtn:CheckNeedDownload(self._MPModuleName, config.Loc.BFModeTitle)
    if self._bMPNeedDownload and not bMPNeedDownload then
      self:OnCommonDownloadFinished(self._MPModuleName)
    end
    self._bMPNeedDownload = bMPNeedDownload
    self._wtBattleFieldBtn:SetNeedDownload(self._bMPNeedDownload)
    self._wtBattleFieldBtn:SetDownloading(self._wtCommonDownloadBtn:GetIsDownloading(self._MPModuleName))
    if self._bSOLNeedDownload and self._gameModeData[MatchGameMode.WorldGameMode].ID == self._selectedIndex then
      self._wtCommonDownloadBtn:RefreshDownloadState(self._SOLModuleName, config.Loc.IrisModeTitle)
      self._wtPlayBtn:Collapsed()
      self._wtCommonDownloadBtn:Visible()
      return
    end
    if self._bMPNeedDownload and self._gameModeData[MatchGameMode.TDMGameMode].ID == self._selectedIndex then
      self._wtCommonDownloadBtn:RefreshDownloadState(self._MPModuleName, config.Loc.BFModeTitle)
      self._wtPlayBtn:Collapsed()
      self._wtCommonDownloadBtn:Visible()
      return
    end
  end
  self._wtCommonDownloadBtn:Collapsed()
  self._wtPlayBtn:Visible()
end

-- Original source @ModeLobbyView.lua, lines 785-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:SignESCButtonClick]
ModeLobbyView.SignESCButtonClick = function(self)
  LogAnalysisTool.SignButtonClicked(10010007)
  Module.SystemSetting:ShowSystemSettingHDEntrance()
end

-- Original source @ModeLobbyView.lua, lines 790-862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnShow]
ModeLobbyView.OnShow = function(self)
  if DFHD_LUA == 1 and not self._hESCClickHandle then
    self._hESCClickHandle = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self.SignESCButtonClick, self, EDisplayInputActionPriority.UI_HUD)
  end
  if not IsBuildRegionCN() then
    local DirectLoginLogic = require("DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS")
    local arrivalType = DirectLoginLogic.GetAndConsumeModeSelectArrival()
    local DirectLoginTracker = require("DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS")
    DirectLoginTracker.ReportModeSelectPageArrived(arrivalType)
  end
  Module.IrisSafeHouse.Config.evtModeHallShow:Invoke()
  local selectMode = Facade.ConfigManager:GetUserInt("LobbySelectedMode", -1)
  if selectMode == -1 or self._gameModeData[selectMode] == nil or selectMode ~= MatchGameMode.TDMGameMode and selectMode ~= MatchGameMode.WorldGameMode then
    if UGameplayBlueprintHelper.IsRegionOverseas() then
      self:RefreshBtnStateByGameMode(MatchGameMode.TDMGameMode, true)
    else
      self:RefreshBtnStateByGameMode(MatchGameMode.WorldGameMode, true)
    end
  else
    self:RefreshBtnStateByGameMode(selectMode, true)
  end
  LuaTickController:Get():RegisterTick(self)
  if not IsHD() then
    self:CheckResourceNeedDownload()
  end
  local bNeedFixPak = LiteDownloadManager:CheckFailedMountPaks()
  if bNeedFixPak then
    LiteDownloadManager:ReportPakFixInfoToCrashSight("CHECK")
    if PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
      self:ShowTipPakNeedFix(config.Loc.CheckPakMaybeNeedFix_Android)
    else
      self:ShowTipPakNeedFix(config.Loc.CheckPakMaybeNeedFix)
    end
  end
  local bHasReportGameMode = Facade.ConfigManager:GetBoolean("HasBeenReportGameMode", false)
  if bHasReportGameMode == false then
    Facade.ConfigManager:SetBoolean("HasBeenReportGameMode", true)
    local selectInfo = Facade.ConfigManager:GetString("GAME_MODE_SELECT_RESULT_STYLE", "1,3")
    LogAnalysisTool.DoSendLiteDownloadEvent(99999, "gamemode_select", 0, 0, 0, selectInfo, 0, "", "")
    logerror("[ModeLobbyView] ReportGameMode:" .. selectInfo)
  end
  if PLATFORM_ANDROID or PLATFORM_IOS then
    LiteDownloadManager:CheckBaseModuleState("")
  end
  self:RefreshFriendPlayingData()
end

-- Original source @ModeLobbyView.lua, lines 864-884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:ShowTipPakNeedFix]
ModeLobbyView.ShowTipPakNeedFix = function(self, content)
  LiteDownloadManager:SetLaunchFixPak()

  local function confirmHandle()
    if PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
      local EQuitPreference = import("EQuitPreference")
      local UKismetSystemLibrary = import("KismetSystemLibrary")
      UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, true)
    end
  end

  local function cancelHandle()
  end

  if PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
    Module.CommonTips:ShowConfirmWindow(content, confirmHandle, cancelHandle, config.Loc.CheckPakMaybeNeedFix_Next, config.Loc.CheckPakMaybeNeedFix_Now)
  else
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(content, confirmHandle)
  end
end

-- Original source @ModeLobbyView.lua, lines 886-893.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnHide]
ModeLobbyView.OnHide = function(self)
  self:RemoveESCHandler()
  LuaTickController:Get():RemoveTick(self)
  if self._hScrollTimer then
    Timer.CancelDelay(self._hScrollTimer)
    self._hScrollTimer = nil
  end
end

-- Original source @ModeLobbyView.lua, lines 895-901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:RemoveESCHandler]
ModeLobbyView.RemoveESCHandler = function(self)
  loginfo("[ModeLobbyView] remove esc handler")
  if DFHD_LUA == 1 and self._hESCClickHandle then
    self:RemoveInputActionBinding(self._hESCClickHandle)
    self._hESCClickHandle = nil
  end
end

-- Original source @ModeLobbyView.lua, lines 903-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_ModuleUnlockDataLoaded]
ModeLobbyView.ModuleUnlockDataLoaded = function(self)
  self:_RefreshModeBtnStatus()
end

-- Original source @ModeLobbyView.lua, lines 907-912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_ShowModuleNtf]
ModeLobbyView.ShowModuleNtf = function(self, moduleId)
  if moduleId == SwitchSystemID.SwitchSyetemLobbyEntranceSOL or moduleId == SwitchModuleID.ModuleABTLobbyMP or moduleId == SwitchSystemID.SwitchSystemBHD or moduleId == SwitchSystemID.SwitchSyetemLobbyEntranceMP then
    self:_RefreshModeBtnStatus()
  end
end

-- Original source @ModeLobbyView.lua, lines 914-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:SetPlayerInfo]
ModeLobbyView.SetPlayerInfo = function(self)
  if not isvalid(self._wtPlayerHeadIcon) then
    return
  end
  local playerSimpleInfo = {
    player_id = 0,
    nick_name = Server.SDKInfoServer:GetUserName(),
    level = Server.RoleInfoServer.accountLevel,
    pic_url = Server.RoleInfoServer.picUrl,
    gender = Server.RoleInfoServer.gender,
    safehouse_degree = 0
  }
  local btnTbl = {
    HeadButtonType.AddFriend,
    HeadButtonType.PlayerInformat,
    HeadButtonType.Chat,
    HeadButtonType.KickRoom
  }
  self._wtPlayerHeadIcon:InitPortrait(playerSimpleInfo, HeadIconType.HeadPerInformat, btnTbl)
  self._wtPlayerHeadIcon:CollapsedLevel()
end

-- Original source @ModeLobbyView.lua, lines 948-980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnClose]
ModeLobbyView.OnClose = function(self)
  logwarning("ModeLobbyView:OnClose()")
  self.targetWidget = nil
  if self._relayHandler then
    Timer.CancelDelay(self._relayHandler)
    self._relayHandler = nil
  end
  if isvalid(self._mediaImage) then
    self._mediaImage:StopMedia()
  end
  Facade.UIManager:ClearSubUIByParent(self, self._wtActivityModeScrollBox)
  if self.timeHandler then
    Timer.CancelDelay(self.timeHandler)
    self.timeHandler = nil
  end
  Module.IrisSafeHouse.Config.evtModeHallClose:Invoke()
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  self:RemoveAllLuaEvent()
  if IsHD() then
    self:_EnableGamepadFeature(false)
  end
  if IsPS5Family() then
    local DFMInitialChunkManager = UDFMInitialChunkManager.Get(GetWorld())
    if DFMInitialChunkManager then
      DFMInitialChunkManager.OnPlatformChunksDownloadCompleteDelegate:Remove(self._OnPlatformChunksDownloadFinished, self)
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 982-984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnPlayerInfoBtnClicked]
ModeLobbyView.OnPlayerInfoBtnClicked = function(self)
  Module.RoleInfo:ShowMainPanel(0)
end

-- Original source @ModeLobbyView.lua, lines 986-992.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnSettingBtnClicked]
ModeLobbyView.OnSettingBtnClicked = function(self)
  Module.SystemSetting:ShowSystemSettingMainView()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.ModeHallSetting)
  end
end

-- Original source @ModeLobbyView.lua, lines 994-1004.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnBattleFieldBtnClicked].<upvalue:trunkBF>
ModeLobbyView.OnBattleFieldBtnClicked = function(self)
  _ReportFriendPlayingClickIfNeeded(self._wtBattleFieldBtn, MatchGameMode.TDMGameMode)
  if DFHD_LUA == 0 then
    self:RefreshBtnStateByGameMode(MatchGameMode.TDMGameMode, true)
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.ModeHallMP)
    self:CheckResourceNeedDownload()
  else
    self:OnPlayBtnClicked(false, true)
  end
end

-- Original source @ModeLobbyView.lua, lines 1006-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnIrisWorldBtnClicked].<upvalue:trunkSOL>
ModeLobbyView.OnIrisWorldBtnClicked = function(self)
  _ReportFriendPlayingClickIfNeeded(self._wtIrisWorldBtn, MatchGameMode.WorldGameMode)
  if DFHD_LUA == 0 then
    self:RefreshBtnStateByGameMode(MatchGameMode.WorldGameMode, true)
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.ModeHallSOL)
    self:CheckResourceNeedDownload()
  else
    self:OnPlayBtnClicked(false, true)
  end
end

-- Original source @ModeLobbyView.lua, lines 1018-1027.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnBlackHawkBtnClicked]
ModeLobbyView.OnBlackHawkBtnClicked__L1018_1027 = function(self)
  _ReportFriendPlayingClickIfNeeded(self._wtBlackHawkBtn, MatchGameMode.BlackHawkDown)
  if DFHD_LUA == 0 then
    self:RefreshBtnStateByGameMode(MatchGameMode.BlackHawkDown, true)
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.ModeHallBHD)
    self:CheckResourceNeedDownload()
  else
    self:OnPlayBtnClicked(false, true)
  end
end

-- Original source @ModeLobbyView.lua, lines 1029-1035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:RefreshBtnStateByGameMode]
ModeLobbyView.RefreshBtnStateByGameMode = function(self, gameMode, bSelect)
  for key, value in pairs(self._gameModeData) do
    if value.MatchModeID == gameMode then
      self:RefreshBtnState(value.ID, bSelect)
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 1040-1130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:RefreshBtnState].<upvalue:trunkRefreshBtnState>
ModeLobbyView.RefreshBtnState = function(self, selectedIndex, bSelect)
  if self._selectedIndex == selectedIndex then
    return
  end
  bSelect = setdefault(bSelect, true)
  local mode = self:GetModeByID(selectedIndex)
  if mode.IsActivityMode then
    if self.targetWidget then
      self.targetWidget:Unselect()
    end
    local count = self:OnGetActivityModeItemCount()
    if 0 < count then
      for i = 1, count do
        local itemIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.ModeHallSmallItem, i)
        itemIns = getfromweak(itemIns)
        if itemIns and itemIns:CheckIsSameByID(selectedIndex) then
          self.targetWidget = itemIns
          break
        end
      end
    end
    if bSelect and self.targetWidget then
      self.targetWidget:Selected()
    end
    if self._selectedIndex ~= -1 then
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeSwitch)
    end
  else
    local selectMode = -1
    if mode.MatchModeID == MatchGameMode.TDMGameMode then
      selectMode = 1
      Facade.ConfigManager:SetUserInt("LobbySelectedMode", mode.MatchModeID)
      if self.targetWidget then
        self.targetWidget:Unselect()
      end
      if bSelect then
        self._wtBattleFieldBtn:Selected()
      end
      self.targetWidget = self._wtBattleFieldBtn
      if self._selectedIndex ~= -1 then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeSwitch)
      end
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeSOLStop)
      if not Server.GameModeServer.IsGameModeAudioPlaying then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeMPPlay)
        Server.GameModeServer.IsGameModeAudioPlaying = true
      end
    elseif mode.MatchModeID == MatchGameMode.WorldGameMode then
      selectMode = 2
      Facade.ConfigManager:SetUserInt("LobbySelectedMode", mode.MatchModeID)
      if self.targetWidget then
        self.targetWidget:Unselect()
      end
      if bSelect then
        self._wtIrisWorldBtn:Selected()
      end
      self.targetWidget = self._wtIrisWorldBtn
      if self._selectedIndex ~= -1 then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeSwitch)
      end
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeMPStop)
      Server.GameModeServer.IsGameModeAudioPlaying = nil
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeSOLPlay)
    elseif mode.MatchModeID == MatchGameMode.BlackHawkDown then
      selectMode = 3
      if self.targetWidget then
        self.targetWidget:Unselect()
      end
      if bSelect then
        self._wtBlackHawkBtn:Selected()
      end
      self.targetWidget = self._wtBlackHawkBtn
      if self._selectedIndex ~= -1 then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeSwitch)
      end
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeMPStop)
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIGameModeSOLStop)
      Server.GameModeServer.IsGameModeAudioPlaying = nil
    end
    LogAnalysisTool.SetModeHallModeId(selectMode)
  end
  if mode.VideoName ~= "" and isvalid(self._mediaImage) and Module.CommonWidget:IsMediaFileValid(mode.VideoName) then
    self:PlayMedia(mode.VideoName)
  else
    self:SetBgImage(mode.ImagePath)
  end
  self._selectedIndex = selectedIndex
  Module.IrisSafeHouse.Config.evtModeHallChangeMode:Invoke()
end

-- Original source @ModeLobbyView.lua, lines 1132-1137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:PlayMedia]
ModeLobbyView.PlayMedia = function(self, media)
  self:ShowBgMedia()
  if isvalid(self._mediaImage) then
    self._mediaImage:Play(media)
  end
end

-- Original source @ModeLobbyView.lua, lines 1139-1142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:SetBgImage]
ModeLobbyView.SetBgImage = function(self, path)
  self:ShowBgMedia(false)
  self._wtBgImage:AsyncSetImagePath(path, false)
end

-- Original source @ModeLobbyView.lua, lines 1144-1157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:ShowBgMedia]
ModeLobbyView.ShowBgMedia = function(self, bShow)
  bShow = setdefault(bShow, true)
  if bShow then
    self._wtBgImage:Collapsed()
    if isvalid(self._mediaImage) then
      self._mediaImage:SelfHitTestInvisible()
    end
  else
    self._wtBgImage:SelfHitTestInvisible()
    if isvalid(self._mediaImage) then
      self._mediaImage:Collapsed()
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 1159-1163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnAnimFinished]
ModeLobbyView.OnAnimFinished = function(self, anim)
  if self.WBP_ModeHall_in == anim then
    Module.IrisSafeHouse.Config.evtModeHallOpenAnimFinish:Invoke()
  end
end

-- Original source @ModeLobbyView.lua, lines 1165-1350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnPlayBtnClicked].<upvalue:trunkPlay>
ModeLobbyView.OnPlayBtnClicked = function(self, bIgnoredUnlockState, bCheckConfirmPop)
  logwarning(string.format("[ModeLobbyView] OnPlayBtnClick,selectIndex=%d", self._selectedIndex))
  LogAnalysisTool.SetModeHallClickMode(self.targetWidget:GetPos(), self.targetWidget:GetModeName())
  LogAnalysisTool.SetModeHallEnterGameMode(self.targetWidget:GetGameMode())
  LogAnalysisTool.SetModeHallDeviceArea(Module.LitePackage:GetDeviceRegionCode())
  if IsConsole() then
    local bCanEnterMultiplayerMode = Module.Login:GetCanEnterMultiplayerMode()
    local bHasCheckedPlatformMultiplayerPrivilege = Module.Login.Field.bHasCheckedPlatformMultiplayerPrivilege
    if bCanEnterMultiplayerMode == false and bHasCheckedPlatformMultiplayerPrivilege == true then
      local text = IsPS5Family() and Module.Hall.Config.Loc.MultiplayerResolveWindowTxtPS5 or IsXboxSeries() and Module.Hall.Config.Loc.MultiplayerResolveWindowTxt or ""
      Module.CommonTips:ShowSimpleTip(text)
      return
    end
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIModeConfirm)
  LogAnalysisTool.SignButtonClicked(ButtonIdEnum.ModeHallBegin)
  self._bIsIrisWorldUnlocked = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceSOL) == EFirstLockResult.Open
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceMP) == EFirstLockResult.Open then
    self._bIsBattleFieldUnlocked = Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleABTLobbyMP)
  else
    self._bIsBattleFieldUnlocked = false
  end
  self._bIsBlackHawkUnlocked = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemBHD) == EFirstLockResult.Open
  local mode = self:GetModeByID(self._selectedIndex)

  local function fCheckAndEnterNewMode()
    if mode.IsActivityMode then
      local gameMode = Module.GameMode:GetGameModeByMatchModeId(mode.MatchModeID)
      if gameMode == MatchGameMode.WorldGameMode then
        local bNewPlayerFinished = Module.Guide:IsNewPlayerMatchFinish()
        if bNewPlayerFinished then
          local gameRule = Module.GameMode:GetGameRuleByMatchModeId(mode.MatchModeID)
          if gameRule == MatchGameRule.ArenaGameRule then
            if Server.GameModeServer:CheckArenaIsOnOpen() then
              Module.GCloudSDK:OnModeHallSelectModeReport(Module.GameMode:GetModeHallName(mode.MatchModeID))
              Module.Jump:JumpByID(mode.JumpId)
            else
              Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait, 3)
            end
          elseif gameRule == MatchGameRule.SOLChallengeRule then
            if Server.LobbySOLChallengeServer:IsChallengeModeOpen() then
              local bIsUnlock, lockTip = Module.LobbySOLChallenge:GetSOLChallengeUnLockState()
              if not bIsUnlock then
                Module.CommonTips:ShowSimpleTip(lockTip, 3)
              else
                Module.GCloudSDK:OnModeHallSelectModeReport(Module.SandBoxMap.Config.Loc.SOLChallengeModeText)
                Module.Jump:JumpByID(mode.JumpId)
              end
            else
              Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait, 3)
            end
          elseif gameRule == MatchGameRule.PeakRanksGameRule then
            if Server.LobbySOLChallengeServer:CheckHasPeakRankMode() then
              local bIsUnlock, lockTip = Module.GameMode:GetMatchModeIdLockState(mode.MatchModeID, mode.IsBossMode)
              if not bIsUnlock then
                Module.CommonTips:ShowSimpleTip(lockTip, 3)
              else
                Module.GCloudSDK:OnModeHallSelectModeReport(Module.SandBoxMap.Config.Loc.SOLPeakRankModeText)
                Module.Jump:JumpByID(mode.JumpId)
              end
            else
              Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait, 3)
            end
          else
            local bIsUnLock, lockTip = Module.GameMode:GetMatchModeIdLockState(mode.MatchModeID, mode.IsBossMode)
            if not bIsUnLock then
              Module.CommonTips:ShowSimpleTip(lockTip, 3)
            else
              Module.GCloudSDK:OnModeHallSelectModeReport(Module.GameMode:GetModeHallName(mode.MatchModeID))
              Module.Jump:JumpByID(mode.JumpId)
            end
          end
        else
          Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.ArenaNotCompleteNewPlayer, 3)
        end
      else
        local bIsUnLock, lockTip = Module.BattlefieldEntry:GetIsModeSelectable(mode.MatchModeID)
        if not bIsUnLock then
          Module.CommonTips:ShowSimpleTip(lockTip, 3)
        else
          local data = Module.BattlefieldEntry:GetModeDataByGroupId(mode.MatchModeID)
          local name = mode.ModeTitle
          if not table.isempty(data) then
            name = data.ModeName
          end
          Module.GCloudSDK:OnModeHallSelectModeReport(name)
          Module.Jump:JumpByID(mode.JumpId)
        end
      end
    elseif mode.MatchModeID == MatchGameMode.TDMGameMode then
      if bIgnoredUnlockState or self._bIsBattleFieldUnlocked then
        if bCheckConfirmPop then
          local selectCount = Facade.ConfigManager:GetUserInt("ModeHallSelectBFModeCount", 0)
          if selectCount < self._selectModeMaxCount then
            local fCallback = CreateCallBack(self.GotoMP, self, true)
            Facade.UIManager:AsyncShowUI(UIName2ID.ModeHallConfirmPanel, nil, nil, mode.MatchModeID, Module.IrisSafeHouse.Config.Loc.BFModeTitle, Module.IrisSafeHouse.Config.Loc.BFModeConfirmDetail, fCallback)
          else
            self:GotoMP()
          end
        else
          self:GotoMP()
        end
      elseif self._unlockStatusLoaded then
        local unlockConfig = Server.ModuleSwitcherServer:GetModuleSwitcherConfigById(SwitchSystemID.SwitchSyetemLobbyEntranceMP)
        if unlockConfig and unlockConfig.unlock_timestamp ~= 0 then
          local unlockTimestamp = unlockConfig.unlock_timestamp
          Module.CommonTips:ShowSimpleTip(string.format(Module.IrisSafeHouse.Config.Loc.ModeLockedTip, TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(unlockTimestamp or 0)))
        else
          Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait)
        end
        logwarning(string.format("[ModeLobbyView] OnPlayBtnClick,PleaseWait,selectIndex=%d", self._selectedIndex))
      else
        Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.ModeLoading)
        logwarning(string.format("[ModeLobbyView] OnPlayBtnClick,Modeloading,selectIndex=%d", self._selectedIndex))
      end
    elseif mode.MatchModeID == MatchGameMode.WorldGameMode then
      if bIgnoredUnlockState or self._bIsIrisWorldUnlocked then
        if bCheckConfirmPop then
          local selectCount = Facade.ConfigManager:GetUserInt("ModeHallSelectIrisModeCount", 0)
          if selectCount < self._selectModeMaxCount then
            local fCallback = CreateCallBack(self.GotoSOL, self, true)
            Facade.UIManager:AsyncShowUI(UIName2ID.ModeHallConfirmPanel, nil, nil, mode.MatchModeID, Module.IrisSafeHouse.Config.Loc.IrisModeTitle, Module.IrisSafeHouse.Config.Loc.IrisModeConfirmDetail, fCallback)
          else
            self:GotoSOL()
          end
        else
          self:GotoSOL()
        end
      elseif self._unlockStatusLoaded then
        local unlockConfig = Server.ModuleSwitcherServer:GetModuleSwitcherConfigById(SwitchSystemID.SwitchSyetemLobbyEntranceSOL)
        if unlockConfig and unlockConfig.unlock_timestamp ~= 0 then
          local unlockTimestamp = unlockConfig.unlock_timestamp
          Module.CommonTips:ShowSimpleTip(string.format(Module.IrisSafeHouse.Config.Loc.ModeLockedTip, TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(unlockTimestamp or 0)))
        else
          Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.IrisSafeHouse.Config.Loc.SOLLockReasonForOld)
        end
      else
        Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.ModeLoading)
        logwarning(string.format("[ModeLobbyView] OnPlayBtnClick,Modeloading,selectIndex=%d", self._selectedIndex))
      end
    elseif mode.MatchModeID == MatchGameMode.BlackHawkDown then
      if bIgnoredUnlockState or self._bIsBlackHawkUnlocked then
        if DFHD_LUA == 1 then
          self:GotoBHD()
        else
          Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWaitMobile, 3)
        end
      elseif IsHD() then
        if self._unlockStatusLoaded then
          local unlockConfig = Server.ModuleSwitcherServer:GetModuleSwitcherConfigById(SwitchSystemID.SwitchSystemBHD)
          if unlockConfig and unlockConfig.unlock_timestamp ~= 0 then
            local unlockTimestamp = unlockConfig.unlock_timestamp
            Module.CommonTips:ShowSimpleTip(string.format(Module.IrisSafeHouse.Config.Loc.ModeLockedTip, TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(unlockTimestamp or 0)))
          else
            Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PleaseWait, 3)
          end
        else
          Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.ModeLoading)
          logwarning(string.format("[ModeLobbyView] OnPlayBtnClick,Modeloading,selectIndex=%d", self._selectedIndex))
        end
      end
    end
  end

  self:CheckIsInRoomOrTeam(self.targetWidget:GetGameMode(), fCheckAndEnterNewMode)
end

-- Original source @ModeLobbyView.lua, lines 1352-1376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:GotoMP]
ModeLobbyView.GotoMP = function(self, bNeedCountSelect)
  if bNeedCountSelect then
    local selectCount = Facade.ConfigManager:GetUserInt("ModeHallSelectBFModeCount", 0)
    selectCount = selectCount + 1
    Facade.ConfigManager:SetUserInt("ModeHallSelectBFModeCount", selectCount)
  end
  Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_MP)
  Module.IrisSafeHouse.Config.flowEvtToEnterLobby:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_BattlefieldHall)
  logwarning(string.format("[ModeLobbyView] OnPlayBtnClick,gotoLobby,selectIndex=%d", self._selectedIndex))
  if Module.BattlefieldEntry:GetEnableNewHallModule() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MPApply)
  elseif Server.ArmedForceServer:CheckIsRentalStatus() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
  else
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
  Module.GCloudSDK:OnModeHallSelectModeReport(self._wtBattleFieldBtn:GetModeName())
  logwarning("self._selectedIndex == 1  Facade.UIManager:CloseUI(self) gotoLobby")
end

-- Original source @ModeLobbyView.lua, lines 1378-1401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:GotoSOL]
ModeLobbyView.GotoSOL = function(self, bNeedCountSelect)
  if bNeedCountSelect then
    local selectCount = Facade.ConfigManager:GetUserInt("ModeHallSelectIrisModeCount", 0)
    selectCount = selectCount + 1
    Facade.ConfigManager:SetUserInt("ModeHallSelectIrisModeCount", selectCount)
  end
  if IsHD() then
    Facade.ConfigManager:SetBoolean("MossCheckTransition", true)
  end
  Facade.HallSceneManager:SetEmptyCamera()
  Module.IrisSafeHouse.Config.flowEvtToEnterSafeHouse:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
  else
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
  logwarning(string.format("[ModeLobbyView] OnPlayBtnClick,gotoSafehouse,selectIndex=%d", self._selectedIndex))
  Module.GCloudSDK:OnModeHallSelectModeReport(self._wtIrisWorldBtn:GetModeName())
  logwarning("self._selectedIndex == 2  Facade.UIManager:CloseUI(self) gotoSafehouse")
end

-- Original source @ModeLobbyView.lua, lines 1403-1410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:CheckIsInRoomOrTeam]
ModeLobbyView.CheckIsInRoomOrTeam = function(self, targetGameMode, fCallback)
  if self:CheckIsInTeam(targetGameMode, fCallback) or self:CheckIsInRoom(targetGameMode, fCallback) then
    return
  end
  if fCallback then
    fCallback()
  end
end

-- Original source @ModeLobbyView.lua, lines 1412-1428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:CheckIsInTeam]
ModeLobbyView.CheckIsInTeam = function(self, targetGameMode, fCallback)
  if Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamMatchMode() then
    local teamMode = Server.TeamServer:GetTeamMatchMode().game_mode
    if teamMode and targetGameMode ~= teamMode then
      Module.CommonTips:ShowConfirmWindow(StringUtil.Key2StrFormat(Module.IrisSafeHouse.Config.Loc.ExitTeamConfirmText, {
        modeName = Module.GameMode:GetGameModeName(teamMode)
      }), function()
        Server.TeamServer:ExitTeam(fCallback)
      end)
      return true
    end
  end
  return false
end

-- Original source @ModeLobbyView.lua, lines 1430-1446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:CheckIsInRoom]
ModeLobbyView.CheckIsInRoom = function(self, targetGameMode, fCallback)
  if Server.RoomServer:GetIsInRoom() and Server.RoomServer:GetRoomMode() then
    local teamMode = Server.RoomServer:GetRoomMode().game_mode
    if teamMode and targetGameMode ~= teamMode then
      Module.CommonTips:ShowConfirmWindow(StringUtil.Key2StrFormat(Module.IrisSafeHouse.Config.Loc.ExitRoomConfirmText, {
        modeName = Module.GameMode:GetGameModeName(teamMode)
      }), function()
        Server.RoomServer:ReqQuitRoom(fCallback)
      end)
      return true
    end
  end
  return false
end

-- Original source @ModeLobbyView.lua, lines 1448-1459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:GotoBHD]
ModeLobbyView.GotoBHD = function(self, bNeedCountSelect)
  Module.IrisSafeHouse.Config.flowEvtToEnterLobbyBHD:Invoke("", GGameLevelUrl.LobbyBHD, "Loading2BHD", EGPLoadingDestination.EGPLD_MainHall)
  logwarning(string.format("[ModeLobbyView] OnPlayBtnClick,gotobhd,selectIndex=%d", self._selectedIndex))
  Module.GCloudSDK:OnModeHallSelectModeReport(self._wtBlackHawkBtn:GetModeName())
  logwarning("self._selectedIndex == 3  Facade.UIManager:CloseUI(self) gotobhd")
end

-- Original source @ModeLobbyView.lua, lines 1461-1482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:GotoArena]
ModeLobbyView.GotoArena = function(self, bNeedCountSelect)
  Module.LobbyDisplay:SetCameraType(EMainFlowCtrlType.MainFlowCtrl_SOL)
  Module.IrisSafeHouse:SetForceEnter3DSafeHouse(false)
  Module.IrisSafeHouse:SetNeedJumpToArena(true)
  Module.IrisSafeHouse.Config.flowEvtToEnterSafeHouse:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
  else
    Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
  end
  logwarning(string.format("[ModeLobbyView] OnPlayBtnClick,gotoarena,selectIndex=%d", self._selectedIndex))
  logwarning("self._selectedIndex == 4  Facade.UIManager:CloseUI(self) gotoarena")
end

-- Original source @ModeLobbyView.lua, lines 1484-1496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnJoinTeam]
ModeLobbyView.OnJoinTeam = function(self)
  if Server.TeamServer:GetTeamNum() <= 1 then
    return
  end
  local mathMode = Server.TeamServer:GetTeamMatchMode().game_mode
  if mathMode == MatchGameMode.WorldGameMode then
    self._selectedIndex = 2
  elseif mathMode == MatchGameMode.TDMGameMode then
    self._selectedIndex = 1
  end
  self:OnPlayBtnClicked()
end

-- Original source @ModeLobbyView.lua, lines 1498-1501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnSteamAutoLogin]
ModeLobbyView.OnSteamAutoLogin = function(self, Mode)
  self._selectedIndex = Mode
  self:OnPlayBtnClicked()
end

-- Original source @ModeLobbyView.lua, lines 1503-1596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_RefreshModeBtnStatus].<upvalue:trunkRefreshModeBtnStatus>
ModeLobbyView.RefreshModeBtnStatus = function(self)
  local lockResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceSOL)
  if lockResult == EFirstLockResult.Disappear then
    self._wtIrisWorldBtn:Collapsed()
  elseif lockResult == EFirstLockResult.Close_Lock then
    self._wtIrisWorldBtn:SelfHitTestInvisible()
    self._wtIrisWorldBtn:SetUnLocked(false)
    self._bIsIrisWorldUnlocked = false
  else
    self._wtIrisWorldBtn:SelfHitTestInvisible()
    self._wtIrisWorldBtn:SetUnLocked(true)
    self._bIsIrisWorldUnlocked = true
  end
  lockResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemLobbyEntranceMP)
  if lockResult == EFirstLockResult.Disappear then
    self._wtBattleFieldBtn:Collapsed()
  elseif lockResult == EFirstLockResult.Close_Lock then
    self._wtBattleFieldBtn:SelfHitTestInvisible()
    self._wtBattleFieldBtn:SetUnLocked(false)
    self._bIsBattleFieldUnlocked = false
  else
    self._wtBattleFieldBtn:SelfHitTestInvisible()
    self._bIsBattleFieldUnlocked = Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleABTLobbyMP)
    self._wtBattleFieldBtn:SetUnLocked(self._bIsBattleFieldUnlocked == true and true or false)
  end
  lockResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemBHD, nil, nil, false)
  logwarning("[ GameMode Lock Check ] ModeLobbyView:_RefreshModeBtnStatus() BHD", lockResult)
  local bOverseaHideBHD = not IsBuildRegionCN() and not IsHD()
  if bOverseaHideBHD or lockResult == EFirstLockResult.Disappear then
    self._wtBlackHawkBtn:Collapsed()
    self._wtBlackHawkModePanel:Collapsed()
    if bOverseaHideBHD then
      self._bIsBlackHawkUnlocked = false
    end
  elseif lockResult == EFirstLockResult.Close_Lock then
    if IsPS5Family() and Module.ConsolePackage and not Module.ConsolePackage:IsPlayGoFinished() then
      self._wtBlackHawkBtn:Collapsed()
      self._wtBlackHawkModePanel:Collapsed()
    else
      self._wtBlackHawkModePanel:SelfHitTestInvisible()
      self._wtBlackHawkBtn:SelfHitTestInvisible()
      self._wtBlackHawkBtn:SetUnLocked(false)
      self._bIsBlackHawkUnlocked = false
    end
  elseif IsPS5Family() and Module.ConsolePackage and not Module.ConsolePackage:IsPlayGoFinished() then
    self._wtBlackHawkBtn:Collapsed()
    self._wtBlackHawkModePanel:Collapsed()
  else
    self._wtBlackHawkModePanel:SelfHitTestInvisible()
    self._wtBlackHawkBtn:SelfHitTestInvisible()
    self._wtBlackHawkBtn:SetUnLocked(true)
    self._bIsBlackHawkUnlocked = true
  end
  if not Module.Guide:IsNewPlayerMatchFinish() or not Server.GameModeServer:CheckArenaIsOnOpen() then
    self._bIsArenaUnlocked = false
  else
    self._bIsArenaUnlocked = true
  end
  local count = self:OnGetActivityModeItemCount()
  if 0 < count then
    for i = 1, count do
      local itemIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.ModeHallSmallItem, i)
      itemIns = getfromweak(itemIns)
      if itemIns then
        itemIns:RefreshLockState()
      end
    end
  end
  self._unlockStatusLoaded = true
end

-- Original source @ModeLobbyView.lua, lines 1599-1605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_OnRelayConnected]
ModeLobbyView.OnRelayConnected = function(self)
  self._relayHandler = nil
  self._bRelayConnect = true
  self:_RefreshModeBtnStatus()
  self:InitActivityModeData()
  self:RefreshActivityModeItem()
end

-- Original source @ModeLobbyView.lua, lines 1607-1643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:Update]
ModeLobbyView.Update = function(self, dt)
  if self._bSOLNeedDownload then
    local bIsDownloading = self._wtCommonDownloadBtn:GetIsDownloading(self._SOLModuleName)
    self._wtIrisWorldBtn:SetDownloading(bIsDownloading)
    if bIsDownloading then
      local downloadInfo = self._wtCommonDownloadBtn:GetDownloadInfo(self._SOLModuleName)
      self._wtIrisWorldBtn:SetDownloadInfo(downloadInfo)
    else
      self._bSOLNeedDownload = not LiteDownloadManager:IsDownloadedByModuleName(self._SOLModuleName)
      self._wtIrisWorldBtn:SetNeedDownload(self._bSOLNeedDownload)
      if not self._bSOLNeedDownload then
        self:OnCommonDownloadFinished(self._SOLModuleName)
      end
    end
    if self._gameModeData[MatchGameMode.WorldGameMode].ID == self._selectedIndex then
      self._wtCommonDownloadBtn:RefreshDownloadState(self._SOLModuleName, config.Loc.IrisModeTitle)
    end
  end
  if self._bMPNeedDownload then
    local bIsDownloading = self._wtCommonDownloadBtn:GetIsDownloading(self._MPModuleName)
    self._wtBattleFieldBtn:SetDownloading(bIsDownloading)
    if bIsDownloading then
      local downloadInfo = self._wtCommonDownloadBtn:GetDownloadInfo(self._MPModuleName)
      self._wtBattleFieldBtn:SetDownloadInfo(downloadInfo)
    else
      self._bMPNeedDownload = not LiteDownloadManager:IsDownloadedByModuleName(self._MPModuleName)
      self._wtBattleFieldBtn:SetNeedDownload(self._bMPNeedDownload)
      if not self._bMPNeedDownload then
        self:OnCommonDownloadFinished(self._MPModuleName)
      end
    end
    if self._gameModeData[MatchGameMode.TDMGameMode].ID == self._selectedIndex then
      self._wtCommonDownloadBtn:RefreshDownloadState(self._MPModuleName, config.Loc.BFModeTitle)
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 1647-1653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:OnModeBtnHovered]
ModeLobbyView.OnModeBtnHovered = function(self, index)
  logwarning("[ModeHall]OnModeBtnHovered=", index)
  if self._selectedIndex == index then
    return
  end
  self:RefreshBtnState(index)
end

-- Original source @ModeLobbyView.lua, lines 1656-1723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_EnableGamepadFeature]
ModeLobbyView.EnableGamepadFeature = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if self._wtDFHorizontalBox and not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtDFHorizontalBox, self, "Hittest")
      if self._wtNavGroup then
        self._wtNavGroup:AddNavWidgetToArray(self._wtIrisWorldBtn)
        self._wtNavGroup:AddNavWidgetToArray(self._wtBattleFieldBtn)
        self._wtNavGroup:SetAnalogCursorStickySlowdownFactor(1.0)
      end
    end
    if not self._wtNavGroup_1 and self._wtActivityModeScrollBox then
      self._wtNavGroup_1 = WidgetUtil.RegisterNavigationGroup(self._wtDFHorizontalBox_1, self, "Hittest")
      self._wtNavGroup_1:SetScrollRecipient(self._wtActivityModeScrollBox)
      self._wtNavGroup_1:AddNavWidgetToArray(self._wtBlackHawkBtn)
      self._wtNavGroup_1:AddNavWidgetToArray(self._wtActivityModeScrollBox)
      self._wtNavGroup_1:SetNavSelectorWidgetVisibility(true)
      self._wtNavGroup_1:SetAnalogCursorStickySlowdownFactor(1.0)
    end
    local navStrategy = self._wtNavGroup_1:GetOwnerNavStrategy()
    if navStrategy then
      navStrategy:SetHitPadding(50.0)
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
    if not self._SelectModeInputActionHandle then
      self._SelectModeInputActionHandle = self:AddInputActionBinding("Select_Gamepad", EInputEvent.IE_Pressed, self._OnSelectMode, self, EDisplayInputActionPriority.UI_Stack)
    end
    if not self._ActionSettings then
      self._ActionSettings = self:AddInputActionBinding("OpenSettings", EInputEvent.IE_Pressed, self.OnSettingBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
      if self._wtSettingBtnIcon then
        self._wtSettingBtnIcon:Visible()
        self._wtSettingBtnIcon:SetOnlyDisplayOnGamepad(true)
        self._wtSettingBtnIcon:InitByDisplayInputActionName("OpenSettings", true, 0, true)
      end
    end
  else
    if self._wtNavGroup then
      WidgetUtil.RemoveNavigationGroup(self)
      self._wtNavGroup = nil
      self._wtNavGroup_1 = nil
    end
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    if self._SelectModeInputActionHandle then
      self:RemoveInputActionBinding(self._SelectModeInputActionHandle)
      self._SelectModeInputActionHandle = nil
    end
    if self._ActionSettings then
      self:RemoveInputActionBinding(self._ActionSettings)
      self._ActionSettings = nil
    end
  end
end

-- Original source @ModeLobbyView.lua, lines 1725-1727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_OnSelectMode]
ModeLobbyView.OnSelectMode = function(self)
  self:OnPlayBtnClicked(false, true)
end

-- Original source @ModeLobbyView.lua, lines 1729-1744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_TryRestoreNavFocus]
ModeLobbyView.TryRestoreNavFocus = function(self)
  if not IsHD() then
    return
  end
  local mode = self:GetModeByID(self._selectedIndex)
  if mode.IsActivityMode then
    if isvalid(self._wtNavGroup_1) then
      self._wtNavGroup_1:RestoreFocus()
    end
  elseif isvalid(self._wtNavGroup) then
    self._wtNavGroup:RestoreFocus()
  end
end

-- Original source @ModeLobbyView.lua, lines 1746-1750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_OnPlatformChunksDownloadFinished]
ModeLobbyView.OnPlatformChunksDownloadFinished = function(self)
  if IsPS5Family() and self._wtBlackHawkBtn then
    self:_RefreshModeBtnStatus()
  end
end

-- Original source @ModeLobbyView.lua, lines 1753-1756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall.ModeLobbyView][string:_OnModeUpdate]
ModeLobbyView.OnModeUpdate = function(self)
  self:InitActivityModeData()
  self:RefreshActivityModeItem()
end

return ModeLobbyView
