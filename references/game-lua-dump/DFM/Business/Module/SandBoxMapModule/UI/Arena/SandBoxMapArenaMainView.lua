-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView
-- Debug sources: @SandBoxMapArenaMainView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapArenaMainView = {}

-- Original source @SandBoxMapArenaMainView.lua, lines 16-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:Ctor]
SandBoxMapArenaMainView.Ctor = function(self)
  self._wtModeTitle = self:Wnd("DFTextBlock_59", UITextBlock)
  self._wtModeSubTitle = self:Wnd("DFTextBlock_150", UITextBlock)
  self._wtModeDetail = self:Wnd("DFTextBlock_149", UITextBlock)
  self._wtModeBGImage = self:Wnd("DFImage_117", UIImage)
  self._wtModeSeasonPanel = self:Wnd("DFCanvasPanel_159", UIWidgetBase)
  self._wtModeSeasonText = self:Wnd("DFTextBlock_154", UITextBlock)
  self._wtModeBetaImage = self:Wnd("DFImage_BETA", UIImage)
  if self._wtModeBetaImage then
    self._wtModeBetaImage:Collapsed()
  end
  self._wtModeInstruction = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  self._wtModeInstruction:SetCallback(self._OnModeInstructionCheckStateChanged, self)
  self._wtModeTimeLimit = self:Wnd("DFRichTextBlock_61", UITextBlock)
  self._wtModeLevelLimit = self:Wnd("DFRichTextBlock", UITextBlock)
  self._wtModeRankLimitPanel = self:Wnd("DFCanvasPanel_2", UIWidgetBase)
  self._wtModeRankLimit = self:Wnd("DFRichTextBlock_2", UITextBlock)
  self._wtMapLookBtn = self:Wnd("wtCommonButtonV1S2_1", DFCommonButtonOnly)
  self._wtMapLookBtn:Event("OnClicked", self._onClickLookMapBtn, self)
  self._wtConfirmBtn = self:Wnd("wtCommonButtonV1S1_1", DFCommonButtonOnly)
  self._wtConfirmBtn:Event("OnClicked", self._onClickConfirmBtn, self)
  self._wtSelectMapPanel = self:Wnd("PlatformPaddingBox_7", UIWidgetBase)
  self._wtSelectMapText = self:Wnd("DFRichTextBlock_1", UITextBlock)
  self._wtSOLChallengeTipsPanel = self:Wnd("PlatformPaddingBox_8", UIWidgetBase)
  self._wtSOLChallengeTipsBox = self:Wnd("DFVerticalBox_2", UIWidgetBase)
  self._wtSOLChallengeTipsBox:SelfHitTestInvisible()
  self._wtSOLChallengeTip1Panel = self:Wnd("DFHorizontalBox_171", UIWidgetBase)
  self._wtSOLChallengeTip1Image = self:Wnd("DFImage_119", UIImage)
  self._wtSOLChallengeTip1Text = self:Wnd("DFRichTextBlock_3", UITextBlock)
  self._wtSOLChallengeTip2PanelBtn = self:Wnd("DFButton_0", UIButton)
  self._wtSOLChallengeTip2Panel = self:Wnd("DFHorizontalBox", UIWidgetBase)
  self._wtSOLChallengeTip2Image = self:Wnd("DFImage_3", UIImage)
  self._wtSOLChallengeTip2Text = self:Wnd("DFRichTextBlock_4", UITextBlock)
  self._wtSOLChallengeTip2TicketImage = self:Wnd("DFImage_172", UIImage)
  self._wtSOLChallengeTip2TicketText = self:Wnd("DFTextBlock_260", UITextBlock)
  if DFHD_LUA == 1 then
    self._wtSkuTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_884", self._OnSkuHovered, self._OnSkuUnhovered)
  else
    self._wtSkuTipsAnchor = self:Wnd("DFTipsAnchor_884", UIWidgetBase)
    self._wtSOLChallengeTip2PanelBtn:Event("OnClicked", self._OnSkuClicked, self)
  end
  if IsHD() then
    self._wtMapLookBtn:SetDisplayInputAction("Common_ButtonLeft_Gamepad", false, nil, true)
    self._wtConfirmBtn:SetDisplayInputAction("ArenaStart", false, nil, true)
  end
  self._wtDownloadRoot = self:Wnd("WBP_StrategicSelection_DownloadButton", UIWidgetBase)
  self._wtDownloadBtn = self._wtDownloadRoot:Wnd("Button_Download", UIButton)
  self._wtDownloadBtn:Event("OnClicked", self.OnDownloadBtnClick, self)
  self._wtDownloadProgressBar = self._wtDownloadRoot:Wnd("ProgressBar_Download", UIButton)
  self._wtDownloadInfo = self._wtDownloadRoot:Wnd("TextBlock_DownloadInfo", UITextBlock)
  if IsHD() then
    self._wtDownloadKey = self._wtDownloadRoot:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
    if self._wtDownloadKey then
      self._wtDownloadKey:InitByDisplayInputActionName("ArenaStart", true, 0, false)
    end
  end
  self._arenaPointIds = {}
  self._wtSOLChallengeSlot = self:Wnd("DFNamedSlot_SOLChallenge", UIWidgetBase)
end

-- Original source @SandBoxMapArenaMainView.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnOpen]
SandBoxMapArenaMainView.OnOpen = function(self)
  loginfo("[SandBoxMapArenaMainView] OnOpen")
end

-- Original source @SandBoxMapArenaMainView.lua, lines 83-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnClose]
SandBoxMapArenaMainView.OnClose = function(self)
  loginfo("[SandBoxMapArenaMainView] OnClose")
  self:RemoveAllLuaEvent()
end

-- Original source @SandBoxMapArenaMainView.lua, lines 88-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnShow]
SandBoxMapArenaMainView.OnShow = function(self)
  loginfo("[SandBoxMapArenaMainView] OnShow")
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnArenaMapSelected, self.RefreshSelectMap, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamInfosUpdated, self._OnTeamInfoUpdated, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnArenaGameRuleWindowClose, self._OnArenaGameRuleWindowClose, self)
  self:AddLuaEvent(Server.LobbySOLChallengeServer.Events.evtOnRegisterSuccess, self.OnRegisterSuccess, self)
  if IsHD() then
    self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self._OnStackUIChanged, self)
    self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged, self._OnPackStateChanged, self)
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 101-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnHide]
SandBoxMapArenaMainView.OnHide = function(self)
  loginfo("[SandBoxMapArenaMainView] OnHide")
  self:_OnSkuUnhovered()
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtOnArenaMapSelected)
  self:RemoveLuaEvent(Server.TeamServer.Events.evtTeamInfosUpdated)
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtOnArenaGameRuleWindowClose)
  self:RemoveLuaEvent(Server.LobbySOLChallengeServer.Events.evtOnRegisterSuccess)
  if IsHD() then
    self:RemoveLuaEvent(Facade.UIManager.Events.evtStackUIChanged)
    self:RemoveLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged)
  end
  self:_CleanUpSOLChallengeRewardEntrance()
end

-- Original source @SandBoxMapArenaMainView.lua, lines 115-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnShowBegin]
SandBoxMapArenaMainView.OnShowBegin = function(self)
  loginfo("[SandBoxMapArenaMainView] OnShowBegin")
  if self:IsAnimationPlaying(self.WBP_Arena_Main_out) then
    self:StopAnimation(self.WBP_Arena_Main_out)
  end
  self:PlayAnimation(self.WBP_Arena_Main_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  if IsHD() then
    self:_InitGamepadInputs()
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 128-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnHideBegin]
SandBoxMapArenaMainView.OnHideBegin = function(self)
  loginfo("[SandBoxMapArenaMainView] OnHideBegin")
  if IsHD() then
    self:_DisableGamepadInputs()
  end
  if self:IsAnimationPlaying(self.WBP_Arena_Main_in) then
    self:StopAnimation(self.WBP_Arena_Main_in)
  end
  self:PlayAnimation(self.WBP_Arena_Main_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  LuaTickController:Get():RemoveTick(self)
end

-- Original source @SandBoxMapArenaMainView.lua, lines 142-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_OnModeInstructionCheckStateChanged]
SandBoxMapArenaMainView.OnModeInstructionCheckStateChanged = function(self, bChecked)
  if bChecked then
    self:ShowGameRuleTip()
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 148-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:ShowGameRuleTip]
SandBoxMapArenaMainView.ShowGameRuleTip = function(self)
  if self._mapCfg then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapArenaTipWindow, nil, nil, self._mapCfg.GameRuleDescription)
  else
    logerror("[SandBoxMapArenaMainView] ShowGameRuleTip failed by no mapcfg")
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_OnArenaGameRuleWindowClose]
SandBoxMapArenaMainView.OnArenaGameRuleWindowClose = function(self)
  self._wtModeInstruction:SetIsChecked(false, false)
end

-- Original source @SandBoxMapArenaMainView.lua, lines 160-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnRegisterSuccess]
SandBoxMapArenaMainView.OnRegisterSuccess = function(self)
  Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.RegisterChallengeSuccess)
  Module.SandBoxMap:SetCanSetJumpToArmedForce(false)
  self:RefreshView()
  local matchMode
  if not Server.LobbySOLChallengeServer:GetPlayerIsForbidNewMatch() then
    matchMode = Module.LobbySOLChallenge:GetNextMatchMode()
  else
    matchMode = Server.GameModeServer:GetMatchMode()
  end
  if matchMode then
    Module.SandBoxMap.Field:SetSelectedMatchMode(matchMode)
    Module.SandBoxMap.Config.evtOnSOLChallengeConfirm:Invoke()
  else
    logerror("[SandBoxMapArenaMainView] SOLChallenge not exist next mode")
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 178-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:RefreshView]
SandBoxMapArenaMainView.RefreshView = function(self)
  loginfo("[SandBoxMapArenaMainView] RefreshView")
  self:_RefreshSOLChallengeRewardEntrance()
  self._wtModeInstruction:SelfHitTestInvisible()
  local configs = Facade.TableManager:GetTable("SandBoxMapArenaConfig")
  local mapCfg
  local textFormat = Module.SandBoxMap.Config.Loc.TextHighlightFormat2
  if self:IsArena() then
    self._wtModeSeasonPanel:Collapsed()
    LuaTickController:Get():RemoveTick(self)
    self._wtDownloadRoot:Collapsed()
    self._wtConfirmBtn:Visible()
    if self._gameRuleTipHandle then
      self:RemoveInputActionBinding(self._gameRuleTipHandle)
      self._gameRuleTipHandle = nil
    end
    self._wtModeInstruction:Collapsed()
    self._wtConfirmBtn:SetIsEnabledStyle(true)
    self._wtSelectMapPanel:SelfHitTestInvisible()
    self._wtSOLChallengeTipsPanel:Collapsed()
    self._wtModeRankLimitPanel:Collapsed()
    self._wtModeSubTitle:Collapsed()
    self._wtConfirmBtn:SetMainTitle(Module.SandBoxMap.Config.Loc.StartActionText)
    self._wtMapLookBtn:SetMainTitle(Module.BattlefieldEntry.Config.Loc.SelectMap)
    self._arenaPointIds = Server.GameModeServer:GetArenaPointIds()
    Module.SandBoxMap.Field:RefreshArenaMatchModes(self._arenaPointIds[1])
    self:RefreshSelectMap()
    local ret, matchModes = Server.GameModeServer:GenArenaMatchModesByWorldEntrancCfg(self._arenaPointIds[1])
    local matchMode = matchModes[1]
    if matchMode then
      for key, value in pairs(configs) do
        if value.GameRule == matchMode.game_rule then
          mapCfg = value
          break
        end
      end
      self._mapCfg = mapCfg
      if not mapCfg then
        self._wtModeTitle:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.MapNotExist, matchMode.game_rule))
        logerror(StringUtil.SequentialFormat("[SandBoxMap] mapid:{0} gamerule:{1} not exist in MapConfig!", matchMode.map_id, matchMode.game_rule))
      else
        self._wtModeTitle:SetText(Module.GameMode:GetGameRuleName(matchMode.game_rule))
        if mapCfg.LimitDescription and mapCfg.LimitDescription ~= 0 then
          local second = tonumber(mapCfg.LimitDescription)
          local timeStr = TimeUtil.GetSecondsFormatMMSSStr(second)
          local tipText = StringUtil.SequentialFormat(textFormat, timeStr)
          self._wtModeTimeLimit:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ArenaTimeLimitText, tipText))
        else
          local tipText = StringUtil.SequentialFormat(textFormat, Module.SandBoxMap.Config.Loc.NoLimitText)
          self._wtModeTimeLimit:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ArenaTimeLimitText, tipText))
        end
        self._wtModeDetail:SetText(mapCfg.ModeDescription)
        self._wtModeBGImage:AsyncSetImagePath(mapCfg.BannerResource, false)
      end
      local needLevel = Server.GameModeServer:GetArenaUnlockLevel(matchMode.game_rule)
      if needLevel and needLevel ~= 0 then
        local levelTip = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.UnlockLevelText, needLevel)
        self._wtModeLevelLimit:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ArenaLevelLimitText, StringUtil.SequentialFormat(textFormat, levelTip)))
      else
        self._wtModeLevelLimit:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ArenaLevelLimitText, StringUtil.SequentialFormat(textFormat, Module.SandBoxMap.Config.Loc.NoLimitText)))
      end
    else
      self._wtModeTitle:SetText(Module.SandBoxMap.Config.Loc.MapNotExist)
    end
  else
    self._wtModeSeasonPanel:SelfHitTestInvisible()
    self._wtModeSeasonText:SetText("S" .. Server.LobbySOLChallengeServer:GetSeasonNumber())
    self:_CheckShowDownloadInfo()
    local ticketItemId = Server.LobbySOLChallengeServer:GetTicketItemId()
    local item = Server.CollectionServer:GetCollectionItemById(ticketItemId)
    Server.CurrencyServer:RefreshCurrencyNum(ticketItemId, 1, item and item.num or 0)
    if not self._gameRuleTipHandle then
      self._gameRuleTipHandle = self:AddInputActionBinding("ShowTip_Gamepad", EInputEvent.IE_Pressed, self.ShowGameRuleTip, self, EDisplayInputActionPriority.UI_Pop)
    end
    self._wtModeInstruction:SelfHitTestInvisible()
    for key, value in pairs(configs) do
      if value.GameRule == MatchGameRule.SOLChallengeRule then
        mapCfg = value
        break
      end
    end
    self._mapCfg = mapCfg
    if not mapCfg then
      self._wtModeTitle:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.MapNotExist, MatchGameRule.SOLChallengeRule))
      logerror(StringUtil.SequentialFormat("[SandBoxMap] gamerule:{0} not exist in MapConfig!", MatchGameRule.SOLChallengeRule))
    else
      self._wtModeTitle:SetText(Module.SandBoxMap.Config.Loc.SOLChallengeModeText)
      self._wtModeDetail:SetText(mapCfg.ModeDescription)
      self._wtModeBGImage:AsyncSetImagePath(mapCfg.BannerResource, false)
    end
    self._wtSelectMapPanel:Collapsed()
    self._wtSOLChallengeTipsPanel:SelfHitTestInvisible()
    self._wtModeRankLimitPanel:SelfHitTestInvisible()
    self._wtModeSubTitle:SelfHitTestInvisible()
    self._wtMapLookBtn:SetMainTitle(Module.SandBoxMap.Config.Loc.ViewMapText)
    if not Server.LobbySOLChallengeServer:GetHasRegistered() then
      self._wtConfirmBtn:SetMainTitle(Module.SandBoxMap.Config.Loc.SignUpText)
    else
      self._wtConfirmBtn:SetMainTitle(Module.SandBoxMap.Config.Loc.StartActionText)
    end
    local needLevel = Server.LobbySOLChallengeServer:GetLimitLevel()
    if needLevel and needLevel ~= 0 then
      local levelTip = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.UnlockLevelText, needLevel)
      self._wtModeLevelLimit:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ArenaLevelLimitText, StringUtil.SequentialFormat(textFormat, levelTip)))
    else
      self._wtModeLevelLimit:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ArenaLevelLimitText, StringUtil.SequentialFormat(textFormat, Module.SandBoxMap.Config.Loc.NoLimitText)))
    end
    local needRank = Server.LobbySOLChallengeServer:GetLimitRank()
    if needRank and needRank ~= 0 then
      local data = Module.Ranking:GetMinorRankData(needRank)
      local rankTip = StringUtil.SequentialFormat(textFormat, data.RankName)
      self._wtModeRankLimit:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ArenaRankLimitText, rankTip))
    else
      local rankTip = StringUtil.SequentialFormat(textFormat, Module.SandBoxMap.Config.Loc.NoLimitText)
      self._wtModeRankLimit:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ArenaRankLimitText, rankTip))
    end
    local startTime, endTime = Server.LobbySOLChallengeServer:GetModeOpenTime()
    local subTabText = string.format("%s-%s", TimeUtil.TransTimestamp2AYYMMDDStr(startTime), TimeUtil.TransTimestamp2AYYMMDDStr(endTime))
    self._wtModeSubTitle:SetText(subTabText)
    startTime, endTime = Server.LobbySOLChallengeServer:GetMatchScheduleOpenTime()
    subTabText = string.format("%s-%s", TimeUtil.TransTimestamp2MMDDHHMMStr(startTime, "MM/DDHHMM"), TimeUtil.TransTimestamp2MMDDHHMMStr(endTime, "MM/DDHHMM"))
    self._wtModeTimeLimit:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.MatchStartTimeText, subTabText))
    local curTime = Facade.ClockManager:GetLocalTimestamp()
    if startTime > curTime then
      self._wtConfirmBtn:SetIsEnabledStyle(false)
      self._wtSOLChallengeTip1Panel:Collapsed()
      self._wtSOLChallengeTip2PanelBtn:SelfHitTestInvisible()
      self._wtSOLChallengeTip2TicketImage:Collapsed()
      self._wtSOLChallengeTip2TicketText:Collapsed()
      local delta = startTime - curTime
      self._wtSOLChallengeTip2Text:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLChallengeStartTimeText, TimeUtil.TransSeconds2Str(delta)))
      self._wtSOLChallengeTip2Image:AsyncSetImagePath(Module.SandBoxMap.Config.ArenaTipIcon.Warning, false)
      return
    elseif endTime < curTime then
      self._wtConfirmBtn:SetIsEnabledStyle(false)
      self._wtSOLChallengeTip1Panel:Collapsed()
      self._wtSOLChallengeTip2PanelBtn:SelfHitTestInvisible()
      self._wtSOLChallengeTip2TicketImage:Collapsed()
      self._wtSOLChallengeTip2TicketText:Collapsed()
      self._wtSOLChallengeTip2Text:SetText(Module.SandBoxMap.Config.Loc.ChallengeFinishText)
      self._wtSOLChallengeTip2Image:AsyncSetImagePath(Module.SandBoxMap.Config.ArenaTipIcon.Warning, false)
      return
    end
    local bUnlock = true
    if needLevel and needLevel ~= 0 then
      local seasonLevel = Server.RoleInfoServer.seasonLevel
      if needLevel <= seasonLevel then
        self._wtSOLChallengeTip2PanelBtn:Collapsed()
      else
        bUnlock = false
        self._wtSOLChallengeTip2Image:AsyncSetImagePath(Module.SandBoxMap.Config.ArenaTipIcon.Warning, false)
        self._wtSOLChallengeTip2PanelBtn:SelfHitTestInvisible()
        self._wtSOLChallengeTip2TicketImage:Collapsed()
        self._wtSOLChallengeTip2TicketText:Collapsed()
        self._wtSOLChallengeTip2Text:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SeasonLevelNotEnoughText, StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.UnlockLevelText, needLevel)))
      end
    else
      self._wtSOLChallengeTip2PanelBtn:Collapsed()
    end
    if needRank and needRank ~= 0 then
      local data = Module.Ranking:GetMinorRankData(needRank)
      local curRank = Server.RankingServer:GetMinorLevel()
      if needRank <= curRank then
        self._wtSOLChallengeTip1Panel:Collapsed()
      else
        bUnlock = false
        self._wtSOLChallengeTip1Image:AsyncSetImagePath(Module.SandBoxMap.Config.ArenaTipIcon.Warning, false)
        self._wtSOLChallengeTip1Panel:SelfHitTestInvisible()
        self._wtSOLChallengeTip1Text:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.RankNotEnoughText, data.RankName))
      end
    else
      self._wtSOLChallengeTip1Panel:Collapsed()
    end
    self._wtConfirmBtn:SetIsEnabledStyle(bUnlock)
    if bUnlock then
      if Server.LobbySOLChallengeServer:GetHasRegistered() then
        self._wtSOLChallengeTip2PanelBtn:SelfHitTestInvisible()
        self._wtSOLChallengeTip2TicketImage:Collapsed()
        self._wtSOLChallengeTip2TicketText:Collapsed()
        local delta = endTime - curTime
        self._wtSOLChallengeTip2Text:SetText(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLChallengeEndTimeText, TimeUtil.TransSeconds2Str(delta)))
        self._wtSOLChallengeTip2Image:AsyncSetImagePath(Module.SandBoxMap.Config.ArenaTipIcon.Time, false)
      else
        self._wtSOLChallengeTip2PanelBtn:Visible()
        self._wtSOLChallengeTip2TicketImage:SelfHitTestInvisible()
        self._wtSOLChallengeTip2TicketText:SelfHitTestInvisible()
        self._wtSOLChallengeTip2Text:SetText(Module.SandBoxMap.Config.Loc.RegisterChallengeCostTicket)
        self._wtSOLChallengeTip2Image:AsyncSetImagePath(Module.SandBoxMap.Config.ArenaTipIcon.Warning, false)
        local ticketItem = Server.CollectionServer:GetCollectionItemById(Server.LobbySOLChallengeServer:GetTicketItemId())
        if ticketItem then
          self._wtSOLChallengeTip2TicketImage:AsyncSetImagePath(ticketItem.itemIconPath, false)
        end
        self._wtSOLChallengeTip2TicketText:SetText(1)
      end
    end
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 380-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_OnTeamInfoUpdated]
SandBoxMapArenaMainView.OnTeamInfoUpdated = function(self)
  loginfo("SandBoxMapArenaMainView:_OnTeamInfoUpdated")
  Module.SandBoxMap.Field:RefreshArenaMatchModes(self._arenaPointIds[1])
  self:RefreshSelectMap()
end

-- Original source @SandBoxMapArenaMainView.lua, lines 386-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnAnimFinished]
SandBoxMapArenaMainView.OnAnimFinished = function(self, anim)
end

-- Original source @SandBoxMapArenaMainView.lua, lines 389-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:CheckHasFreeTicket]
SandBoxMapArenaMainView.CheckHasFreeTicket = function(self)
  local activityIdList = Server.LobbySOLChallengeServer:GetFreeTicketActivityIdList()
  local activityInfo
  local tickeItemId = Server.LobbySOLChallengeServer:GetTicketItemId()
  for _, activityId in pairs(activityIdList) do
    activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityId)
    if activityInfo then
      for _, taskInfo in pairs(activityInfo.task_info or {}) do
        if taskInfo.state == ActivityTaskState.ActivityTaskStateCompleted then
          for _, award in pairs(taskInfo.awards) do
            if award.prop.id == tickeItemId then
              return true, tonumber(activityInfo.info3) or 0
            end
          end
        end
      end
      break
    end
  end
  return false, 0
end

-- Original source @SandBoxMapArenaMainView.lua, lines 411-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_onClickConfirmBtn]
SandBoxMapArenaMainView.onClickConfirmBtn = function(self)
  loginfo("[SandBoxMapArenaMainView] _onClickConfirmBtn")
  if Server.MatchServer:GetIsMatching() then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.CantSetInMatching)
    return
  end
  if self:_IsRewardEntranceFocused() then
    self._bNeedRestoreRewardEntranceFocus = true
    Module.LobbySOLChallenge:OpenSOLChallengeReward()
    return
  end
  if Server.TeamServer:IsMember() then
    Module.CommonTips:ShowSimpleTip(Module.BattlefieldEntry.Config.Loc.OnlyCaptainCanSelectMap)
    return
  end
  if self:IsArena() then
    local matchModes = Module.SandBoxMap.Field:GetArenaMatchModes()
    local leastCount = Module.SandBoxMap:GetArenaLeastMapCount()
    if table.isempty(matchModes) then
      Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotOpen)
    else
      local matchMode = matchModes[1]
      if Server.GameModeServer:CheckArenaIsUnLock(matchMode.game_rule) then
        local validMatchModes = {}
        for key, value in pairs(matchModes) do
          if not Server.GameModeServer:CheckMatchModeIsLocked(value.match_mode_id) then
            table.insert(validMatchModes, value)
          end
        end
        Module.SandBoxMap.Field:SetArenaMatchModes(validMatchModes)
        self:RefreshSelectMap()
        if table.isempty(validMatchModes) then
          Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotOpen)
        else
          local selectCount = #validMatchModes
          if leastCount <= selectCount then
            Module.SandBoxMap.Config.evtOnArenaConfirm:Invoke()
          else
            Module.CommonTips:ShowSimpleTip(StringUtil.PluralTextFormat(Module.BattlefieldEntry.Config.Loc.MapRequiredNum, {num = leastCount}))
          end
        end
      else
        local lockReson = Server.GameModeServer:GetArenaLockReason(matchMode.game_rule)
        if lockReson == GameRuleLockReason.GameRuleLockByLevel then
          local needLevel = Server.GameModeServer:GetArenaUnlockLevel(matchMode.game_rule)
          Module.CommonTips:ShowSimpleTip(string.format(Module.SandBoxMap.Config.Loc.UnlockLevelTip, needLevel))
        elseif lockReson == GameRuleLockReason.GameRuleByOpenTime then
          Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotInOpenTime)
        else
          Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotOpen)
        end
      end
    end
  else
    if self.needDownload then
      self:OnDownloadBtnClick()
      return
    end
    if not Server.LobbySOLChallengeServer:GetHasRegistered() then
      if Server.LobbySOLChallengeServer:IsRegistering() then
        Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.SOLChallengeRegistering)
        return
      end
      local ticketItemId = Server.LobbySOLChallengeServer:GetTicketItemId()
      local item = Server.CollectionServer:GetCollectionItemById(ticketItemId)
      if item and item.num > 0 then
        local function fConfirm()
          Server.LobbySOLChallengeServer:SendRegisterReq()
        end
        
        local itemName = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ItemNumText, ItemConfigTool.GetItemName(ticketItemId), 1)
        local tip
        if Server.TeamServer:IsInTeam() and 1 < Server.TeamServer:GetTeamNum() then
          tip = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLChallengeTeamCostTicketText, itemName)
        else
          tip = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLChallengeCostTicketText, itemName)
        end
        Module.CommonTips:ShowConfirmWindow(tip, fConfirm)
      else
        local function fPurchaseTicket()
          local purchaseWindowHandler
          
          local function fPurchaseSuccess(bSuccess)
            if purchaseWindowHandler then
              Facade.UIManager:CloseUIByHandle(purchaseWindowHandler)
              purchaseWindowHandler = nil
            end
            Server.LobbySOLChallengeServer:SendRegisterReq()
          end
          
          local itemData = Server.LobbySOLChallengeServer:GetTicketPriceInfo()
          if itemData then
            purchaseWindowHandler = Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapPurchasePopWindow, nil, nil, itemData, function(currencyId, fillDiamondNum)
              logerror("[SandBoxMapArenaMainView] SOLChallenge purchase ticket currencyId=", currencyId, fillDiamondNum)
              Server.LobbySOLChallengeServer:SendPurchaseTicketItemReq(fPurchaseSuccess, currencyId, fillDiamondNum)
            end)
          else
            logerror("[SandBoxMapArenaMainView] SOLChallenge Get ticketInfo failed")
          end
        end
        
        local bHasFreeTicket, jumpId = self:CheckHasFreeTicket()
        if bHasFreeTicket then
          local function fTakeFreeTicket()
            Module.Jump:JumpByID(jumpId)
          end
          
          local tip = Module.SandBoxMap.Config.Loc.SOLChallengeHasFreeTicket
          Module.CommonTips:ShowConfirmWindow(tip, fTakeFreeTicket, fPurchaseTicket)
        else
          fPurchaseTicket()
        end
      end
    else
      if Server.LobbySOLChallengeServer:CheckCurRoundIsFinished() then
        Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.ChallengeFinishText)
        return
      end
      
      local function fConfirm()
        local matchMode = Module.LobbySOLChallenge:GetNextMatchMode()
        if matchMode then
          Module.SandBoxMap.Field:SetSelectedMatchMode(matchMode)
          Module.SandBoxMap.Config.evtOnSOLChallengeConfirm:Invoke()
        else
          logerror("[SandBoxMapArenaMainView] SOLChallenge not exist next mode")
        end
      end
      
      if Server.TeamServer:IsInTeam() and 1 < Server.TeamServer:GetTeamNum() then
        Module.CommonTips:ShowConfirmWindow(Module.SandBoxMap.Config.Loc.SOLChallengeStartTipText, fConfirm)
      else
        fConfirm()
      end
    end
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 546-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_onClickLookMapBtn]
SandBoxMapArenaMainView.onClickLookMapBtn = function(self)
  if self:IsArena() then
    loginfo("[SandBoxMapArenaMainView] _onClickLookMapBtn:", self._arenaPointIds[1])
    local matchModes = Module.SandBoxMap.Field:GetArenaMatchModes()
    if table.isempty(matchModes) then
      Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotOpen)
    else
      local matchMode = matchModes[1]
      if Server.GameModeServer:CheckArenaIsUnLock(matchMode.game_rule) then
        Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapArenaMapViewWindow, nil, nil, self._arenaPointIds[1])
      else
        local lockReson = Server.GameModeServer:GetArenaLockReason(matchMode.game_rule)
        if lockReson == GameRuleLockReason.GameRuleLockByLevel then
          local needLevel = Server.GameModeServer:GetArenaUnlockLevel(matchMode.game_rule)
          Module.CommonTips:ShowSimpleTip(string.format(Module.SandBoxMap.Config.Loc.UnlockLevelTip, needLevel))
        elseif lockReson == GameRuleLockReason.GameRuleByOpenTime then
          Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotInOpenTime)
        else
          Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotOpen)
        end
      end
    end
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLChallengeMapView)
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 573-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:RefreshSelectMap]
SandBoxMapArenaMainView.RefreshSelectMap = function(self)
  local targetMatchModes = Module.SandBoxMap.Field:GetArenaMatchModes()
  loginfo("[SandBoxMapArenaMainView] RefreshSelectMap select count", #targetMatchModes)
  self._wtSelectMapText:SetText(StringUtil.PluralTextFormat(Module.SandBoxMap.Config.Loc.SelectedMapCountText, {
    ["0"] = #targetMatchModes
  }))
end

-- Original source @SandBoxMapArenaMainView.lua, lines 580-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_InitGamepadInputs]
SandBoxMapArenaMainView.InitGamepadInputs = function(self)
  if not self._gamepadHandles then
    self._gamepadHandles = {
      self:AddInputActionBinding("Common_ButtonLeft_Gamepad", EInputEvent.IE_Pressed, self._wtMapLookBtn.ButtonClick, self._wtMapLookBtn, EDisplayInputActionPriority.UI_Pop),
      self:AddInputActionBinding("ArenaStart", EInputEvent.IE_Pressed, self._onClickConfirmBtn, self, EDisplayInputActionPriority.UI_Pop)
    }
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 589-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_DisableGamepadInputs]
SandBoxMapArenaMainView.DisableGamepadInputs = function(self)
  if self._gamepadHandles then
    for key, handle in pairs(self._gamepadHandles) do
      self:RemoveInputActionBinding(handle)
    end
    self._gamepadHandles = nil
  end
  if self._gameRuleTipHandle then
    self:RemoveInputActionBinding(self._gameRuleTipHandle)
    self._gameRuleTipHandle = nil
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 604-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:SetNavOwnerWidget]
SandBoxMapArenaMainView.SetNavOwnerWidget = function(self, widget)
  if not IsHD() or widget == nil then
    return
  end
  self._wtNavOwnerWidget = widget
end

-- Original source @SandBoxMapArenaMainView.lua, lines 612-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_RefreshSOLChallengeRewardEntrance]
SandBoxMapArenaMainView.RefreshSOLChallengeRewardEntrance = function(self)
  if not self:IsArena() then
    self:_TryCreateSOLChallengeRewardEntrance()
  else
    self:_CleanUpSOLChallengeRewardEntrance()
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 621-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_TryCreateSOLChallengeRewardEntrance]
SandBoxMapArenaMainView.TryCreateSOLChallengeRewardEntrance = function(self)
  if self._solChallengeRewardEntranceInsId then
    return
  end
  if not self._wtSOLChallengeSlot then
    logwarning("SandBoxMapArenaMainView:_TryCreateSOLChallengeRewardEntrance: DFNamedSlot_SOLChallenge is nil")
    return
  end
  if not Module.LobbySOLChallenge:CheckSOLChallengeOpenTime() then
    logwarning("SandBoxMapArenaMainView:_TryCreateSOLChallengeRewardEntrance: SOLChallenge is not open")
    return
  end
  local weakIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengeRewardEntrance, self._wtSOLChallengeSlot, nil)
  self._solChallengeRewardEntranceInsId = instanceId
  if IsHD() then
    local uiIns = getfromweak(weakIns)
    if uiIns and uiIns._wtBtnEntrance then
      local navOwner = self._wtNavOwnerWidget or self
      self._solChallengeRewardEntranceNavGroup = WidgetUtil.RegisterNavigationGroup(uiIns._wtBtnEntrance, navOwner, "Hittest")
      if self._solChallengeRewardEntranceNavGroup then
        if not self._OnFocusNavGroupReceivedHandle then
          self._OnFocusNavGroupReceivedHandle = self._solChallengeRewardEntranceNavGroup.OnNavGroupFocusReceivedEvent:Add(CreateCPlusCallBack(self._OnNavGroupReceived, self))
        end
        self._solChallengeRewardEntranceNavGroup:AddNavWidgetToArray(uiIns._wtBtnEntrance)
        WidgetUtil.BindCustomBoundaryNavRule(self._solChallengeRewardEntranceNavGroup, self._RewardEntranceBoundaryRule, self)
      end
    end
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 653-661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_OnNavGroupReceived]
SandBoxMapArenaMainView.OnNavGroupReceived = function(self, navGroup)
  loginfo("[SandBoxMapArenaMainView] _OnNavGroupReceived")
  if self._solChallengeRewardEntranceNavGroup and self._solChallengeRewardEntranceNavGroup == navGroup and navGroup ~= Module.SandBoxMap.Field:GetFocusNavGroup() then
    Module.SandBoxMap.Field:SetFocusNavGroup(navGroup)
    Module.SandBoxMap.Config.evtOnNavGroupFocusChanged:Invoke(navGroup)
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 663-672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_RewardEntranceBoundaryRule]
SandBoxMapArenaMainView.RewardEntranceBoundaryRule = function(self, direction)
  if direction == EUINavigation.Left then
    local navOwner = self._wtNavOwnerWidget
    if navOwner and navOwner._wtTabCanvas then
      return navOwner._wtTabCanvas
    end
  end
  return nil
end

-- Original source @SandBoxMapArenaMainView.lua, lines 674-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_IsRewardEntranceFocused]
SandBoxMapArenaMainView.IsRewardEntranceFocused = function(self)
  if not IsHD() then
    return false
  end
  if WidgetUtil.IsGamepad() and self._solChallengeRewardEntranceNavGroup then
    local rootWidget = self._solChallengeRewardEntranceNavGroup:GetRootWidget()
    if rootWidget and UGPUINavigationUtils.IsWidgetInFocusPath(0, rootWidget) then
      return true
    end
  end
  return false
end

-- Original source @SandBoxMapArenaMainView.lua, lines 687-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_OnStackUIChanged]
SandBoxMapArenaMainView.OnStackUIChanged = function(self, operaViewId, operaAction)
  if not IsHD() then
    return
  end
  if operaAction == EStackAction.Pop and self._bNeedRestoreRewardEntranceFocus then
    self._bNeedRestoreRewardEntranceFocus = false
    if self._solChallengeRewardEntranceNavGroup then
      Timer.DelayCall(0, function()
        if self._solChallengeRewardEntranceNavGroup then
          WidgetUtil.TryFocusDefaultWidgetByGroup(self._solChallengeRewardEntranceNavGroup)
        end
      end, self)
    end
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 704-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_CleanUpSOLChallengeRewardEntrance]
SandBoxMapArenaMainView.CleanUpSOLChallengeRewardEntrance = function(self)
  if self._OnFocusNavGroupReceivedHandle and self._solChallengeRewardEntranceNavGroup then
    self._solChallengeRewardEntranceNavGroup.OnNavGroupFocusReceivedEvent:Remove(self._OnFocusNavGroupReceivedHandle)
    self._OnFocusNavGroupReceivedHandle = nil
  end
  if self._solChallengeRewardEntranceNavGroup then
    WidgetUtil.RemoveOneNavigationGroup(self._solChallengeRewardEntranceNavGroup)
    self._solChallengeRewardEntranceNavGroup = nil
  end
  if self._wtSOLChallengeSlot then
    Facade.UIManager:ClearSubUIByParent(self, self._wtSOLChallengeSlot)
  end
  self._solChallengeRewardEntranceInsId = nil
end

-- Original source @SandBoxMapArenaMainView.lua, lines 719-722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:IsArena]
SandBoxMapArenaMainView.IsArena = function(self)
  local modeType = Module.SandBoxMap.Field:GetModeType()
  return modeType == Module.SandBoxMap.Config.EModeType.Arena
end

-- Original source @SandBoxMapArenaMainView.lua, lines 724-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:IsSOLChallenge]
SandBoxMapArenaMainView.IsSOLChallenge = function(self)
  local modeType = Module.SandBoxMap.Field:GetModeType()
  return modeType == Module.SandBoxMap.Config.EModeType.SOLChallenge
end

-- Original source @SandBoxMapArenaMainView.lua, lines 729-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_OnSkuClicked]
SandBoxMapArenaMainView.OnSkuClicked = function(self)
  if self._wtSkuTipHandle then
    Module.CommonTips:RemoveAssembledTips(self._wtSkuTipHandle, self._wtSkuTipsAnchor)
    self._wtSkuTipHandle = nil
  else
    self._wtSkuTipHandle = Module.CommonTips:ShowAssembledTips(self:_GetSkuItemData(), self._wtSkuTipsAnchor)
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 738-742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_OnSkuHovered]
SandBoxMapArenaMainView.OnSkuHovered = function(self)
  if not self._wtSkuTipHandle then
    self._wtSkuTipHandle = Module.CommonTips:ShowAssembledTips(self:_GetSkuItemData(), self._wtSkuTipsAnchor)
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 744-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_OnSkuUnhovered]
SandBoxMapArenaMainView.OnSkuUnhovered = function(self)
  if self._wtSkuTipHandle then
    Module.CommonTips:RemoveAssembledTips(self._wtSkuTipHandle, self._wtSkuTipsAnchor)
    self._wtSkuTipHandle = nil
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 751-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_GetSkuItemData]
SandBoxMapArenaMainView.GetSkuItemData = function(self)
  local data = {
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = Module.BlackSite.Config.Loc.BlackSiteReferencePrice
      }
    },
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SkuCostMoneyText, StringUtil.NumberWithThousandBit(Server.LobbySOLChallengeServer:GetTicketPrice()))
      }
    }
  }
  return data
end

-- Original source @SandBoxMapArenaMainView.lua, lines 769-789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_CheckShowDownloadInfo]
SandBoxMapArenaMainView.CheckShowDownloadInfo = function(self)
  self.needDownload = false
  self.bNeedUpdateDownload = false
  self.needDownload, self.bNeedUpdateDownload = Module.SandBoxMap.Field:CheckSOLChallengeNeedDownload()
  Module.SandBoxMap:RemoveSOLChallengeDownloadEvent()
  if self.needDownload == true then
    Module.SandBoxMap:AddSOLChallengeDownloadEvent()
    self._wtDownloadRoot:Visible()
    self._wtConfirmBtn:Collapsed()
    self.tickTime = 0
    LuaTickController:Get():RemoveTick(self)
    LuaTickController:Get():RegisterTick(self)
    self:RefreshDownloadState()
  else
    self._wtDownloadRoot:Collapsed()
    self._wtConfirmBtn:Visible()
    LuaTickController:Get():RemoveTick(self)
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 791-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_GetNextDownloadKey]
SandBoxMapArenaMainView.GetNextDownloadKey = function(self)
  return Module.SandBoxMap.Field:GetSOLChallengeNextDownloadKey()
end

-- Original source @SandBoxMapArenaMainView.lua, lines 795-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnDownloadBtnClick]
SandBoxMapArenaMainView.OnDownloadBtnClick = function(self)
  loginfo("SandBoxMapArenaMainView:OnDownloadBtnClick")
  if self._bAlreadyClickDownload then
    return
  end
  loginfo("SandBoxMapArenaMainView:OnDownloadBtnClick 1")
  self._bAlreadyClickDownload = true

  local function fClickCallback()
    if isvalid(self) and not hasdestroy(self) then
      self._bAlreadyClickDownload = false
    end
  end

  Timer.DelayCall(0.2, fClickCallback)
  if self.bNeedUpdateDownload then
    self:TryDownload()
  else
    local function fConfirm()
      self:TryDownload()
    end
    
    Module.CommonTips:ShowConfirmWindow(StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ModeResourceDownloadTip, Module.SandBoxMap.Config.Loc.SOLChallengeModeText), fConfirm)
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 818-845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:TryDownload]
SandBoxMapArenaMainView.TryDownload = function(self)
  loginfo("SandBoxMapArenaMainView:TryDownload")
  Module.SandBoxMap.Config.evtOnStrategicSelectionMapDownloadBtnClicked:Invoke()
  self.ModuleKey = self:_GetNextDownloadKey()
  if self.ModuleKey == nil then
    self.needDownload = false
    self.bNeedUpdateDownload = false
    self._wtDownloadRoot:Collapsed()
    self._wtConfirmBtn:Visible()
    return
  end
  loginfo("SandBoxMapArenaMainView:TryDownload 2")
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  if isDownloading == true then
    self.bNeedUpdateDownload = false
    loginfo("SandBoxMapArenaMainView:TryDownload pause", self.ModuleKey)
    Module.ExpansionPackCoordinator:PauseByModuleName(self.ModuleKey)
    LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 2, 4)
  else
    self.bNeedUpdateDownload = true
    loginfo("SandBoxMapArenaMainView:TryDownload download", self.ModuleKey)
    Module.ExpansionPackCoordinator:DownloadByModuleName(self.ModuleKey)
    LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 1, 4)
  end
  self:RefreshDownloadState()
end

-- Original source @SandBoxMapArenaMainView.lua, lines 847-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:RefreshDownloadState]
SandBoxMapArenaMainView.RefreshDownloadState = function(self)
  logwarning("SandBoxMapArenaMainView:RefreshDownloadState")
  self.ModuleKey = self:_GetNextDownloadKey()
  if self.ModuleKey == nil then
    self:_CheckShowDownloadInfo()
    return
  end
  local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(self.ModuleKey)
  if bDownloaded == true then
    logwarning("SandBoxMapArenaMainView:RefreshDownloadState: downloaded", self.ModuleKey)
    self.ModuleKey = nil
    return
  end
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  local isWaiting = Module.ExpansionPackCoordinator:IsWaitingByModuleName(self.ModuleKey)
  if isDownloading then
    self._wtDownloadRoot:SetCppValue("Type", 1)
    self._wtDownloadRoot:Set_Type()
  elseif isWaiting then
    self._wtDownloadRoot:SetCppValue("Type", 2)
    self._wtDownloadRoot:Set_Type()
  else
    self._wtDownloadRoot:SetCppValue("Type", 0)
    self._wtDownloadRoot:Set_Type()
  end
  if Module.ExpansionPackCoordinator:IsInitiatingInstallByModuleName(self.ModuleKey) then
    self._wtDownloadInfo:SetText(Module.ExpansionPackCoordinator.Config.Loc.ExpansionPackInitiatingInstall)
  else
    local remainderSize = self:GetRemainderSize()
    local totalSize = self:GetTotalSize()
    if remainderSize then
      self._wtDownloadProgressBar:SetPercent(totalSize == 0 and 1 or MathUtil.GetTheSecondDecimal((totalSize - remainderSize) / totalSize))
      self._wtDownloadInfo:SetText(string.format("%.1fMB", remainderSize / LiteDownloadMBNum))
    else
      self._wtDownloadInfo:SetText(Module.ExpansionPackCoordinator.Config.Loc.ExpansionPackClickToInstall)
    end
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 894-896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:GetTotalSize]
SandBoxMapArenaMainView.GetTotalSize = function(self)
  return Module.SandBoxMap.Field:GetTotalSize()
end

-- Original source @SandBoxMapArenaMainView.lua, lines 898-900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:GetRemainderSize]
SandBoxMapArenaMainView.GetRemainderSize = function(self)
  return Module.SandBoxMap.Field:GetRemainderSize()
end

-- Original source @SandBoxMapArenaMainView.lua, lines 902-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:Update]
SandBoxMapArenaMainView.Update = function(self, dt)
  if not self.needDownload or self.bNeedUpdateDownload == false then
    return
  end
  self.tickTime = self.tickTime + dt
  if self.tickTime > 0.5 then
    self.tickTime = 0
    self:RefreshDownloadState()
  end
end

-- Original source @SandBoxMapArenaMainView.lua, lines 916-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_OnPackStateChanged]
SandBoxMapArenaMainView.OnPackStateChanged = function(self, moduleName, packState)
  loginfo("SandBoxMapArenaMainView:_OnPackStateChanged", moduleName, packState)
  if self.ModuleKey and self.ModuleKey == moduleName and (packState == Module.ExpansionPackCoordinator.Config.PackState.Paused or packState == Module.ExpansionPackCoordinator.Config.PackState.Wait) and self:IsSOLChallenge() then
    self:RefreshDownloadState()
  end
end

return SandBoxMapArenaMainView
