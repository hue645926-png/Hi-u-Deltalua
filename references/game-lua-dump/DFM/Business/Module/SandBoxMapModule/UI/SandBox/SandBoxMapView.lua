-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView
-- Debug sources: @SandBoxMapView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapView = {}

-- Original source @SandBoxMapView.lua, lines 44-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:Ctor]
SandBoxMapView.Ctor = function(self)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.SandBoxMap.Config.Loc.SandBoxTitle)
  self._wtNightMask = self:Wnd("WBP_Common_ScaleBg_Scenario", UIWidgetBase)
  self._wtTabCanvas = self:Wnd("PlatformPaddingBox_5", UIWidgetBase)
  self._wtImageTabPanel = self:Wnd("DFVerticalBox_Tabs01", UIWidgetBase)
  self._wtNormalTabPanel = self:Wnd("DFVerticalBox_Tabs", UIWidgetBase)
  self._wtImageTabText = self:Wnd("DFTextBlock_149", UIWidgetBase)
  self._wtNormalTabTextPanel = self:Wnd("PlatformPaddingBox_6", UIWidgetBase)
  self._wtParentCanvas = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._wtArenaSlot = self:Wnd("Nameslot_Arena", UIWidgetBase)
  self._wtPeakRankSlot = self:Wnd("Nameslot_PeakMatch", UIWidgetBase)
  self._wtBgBtnHideImage = self:Wnd("wtBgBtnHideImage", UIImage)
  self._wtBgBtn = self:Wnd("BgBtn", UIWidgetBase)
  self._wtBgBtn:Event("OnClicked", self.OnBgBtnClick, self)
  if DFHD_LUA == 1 then
    self._wtBgBtn:Event("OnHovered", self.OnBgBtnHovered, self)
    self._wtBgBtn:Event("OnUnhovered", self.OnBgBtnUnhovered, self)
  end
  self._wtTargetContainer = self:Wnd("TargetContainer", UIWidgetBase)
  self._wtTargetMainPanel = self:Wnd("WBP_StrategicSelection_Scenario", SandBoxMapMainPanel)
  self._wtVoiceEggPanel = self:Wnd("WBP_StrategicSelection_SOL_CommandCenter", UIWidgetBase)
  self._wtVoiceEggPanel:Visible()
  self._wtVoiceEggText = self._wtVoiceEggPanel:Wnd("DFRichTextBlock", UITextBlock)
  self._wtVoiceEggText:SetText("")
  self._wtVoiceTopText = self._wtVoiceEggPanel:Wnd("DFTextBlock_51", UITextBlock)
  self._wtVoiceTopText:SetText(Loc.Connecting_None)
  self._wtCallingBtn = self._wtVoiceEggPanel:Wnd("CallingButton", UIButton)
  self._wtCallingBtn:Event("OnClicked", self.CallingBtnClick, self)
  self._wtBossTaskPanel = self:Wnd("Panel_RedOwlHunting", UIWidgetBase)
  self._wtBossBtn = self:Wnd("WBP_CommonIconButton", DFCommonButtonOnly)
  self._wtBossBtn:Event("OnClicked", self._OnClickBossTask, self)
  self._wtBossTitleText = self:Wnd("DFTextBlock", UITextBlock)
  self._wtBossLevelText = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtBossTaskText = self:Wnd("DFTextBlock_129", UITextBlock)
  self._wtBossTaskText1 = self:Wnd("DFTextBlock_2", UITextBlock)
  self._wtBossLevelImage = self:Wnd("DFImage_7", UIWidgetBase)
  self._wtBossClickImage = self:Wnd("DFImage_8", UIWidgetBase)
  self._wtBossTabEndImage = self:Wnd("DFImage_RedOwlHunting_01", UIWidgetBase)
  self._wtBossBtnKey = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  if self._wtBossBtnKey then
    self._wtBossBtnKey:InitKeyIcon("JumpMandel")
  end
  local reddotData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.RebornGrowthLine, "")
  if reddotData then
    local dataWithStyle = {
      reddotData = reddotData,
      reddotStyle = {
        placeOffset = FVector2D(0, 12)
      }
    }
    self._bossReddot = self._wtBossBtn and Module.ReddotTrie:RegisterStaticReddotDot(self._wtBossBtn, {dataWithStyle})
  end
  self._wtTaskMask = self:Wnd("Image_49", UIWidgetBase)
  self._wtTaskMask:Collapsed()
  self._targetIndex = -1
  self._targetDictCpp = {}
  self._preTargetIndex = -1
  self._targetNameVisible = true
  self._showBottomHeightPer = 0
  self._showTopHeightPer = 0
  self._noConverTimer = 60
  self._callingCD = conversationConstants[1].value
  self._noConverMaxTime = conversationConstants[2].value
  self._collingAfterNone = conversationConstants[3].value
  self._timerHandler = nil
  self._response = false
  self.bNeedDelayRefreshTargetItemLockState = false
  self.bScaled = false
  self._bNeedPlayAnim = false
  self._bNeedJumpMap = false
  self._jumpIndex = -1
  self._bShowTopBar = true
  self._bNeedHideTip = false
  self._tabIndex = -1
  self._bNeedSwitchMode = true
  self:AddLuaEvent(Module.SandBoxMap.Config.evtClickSandBoxTarget, self._OnSandBoxTargetClicked, self)
  if DFHD_LUA == 1 then
    local bShowQuitSummary = false
    if not TeamSvr:IsInTeam() and not gameModeServer:CheckUnknowMode(gameModeServer:GetMatchMode()) then
      bShowQuitSummary = true
    end
    if TeamSvr:IsCaptial() then
      local matchMode = TeamSvr:GetTeamMatchMode()
      if matchMode and matchMode.map_id ~= 0 then
        bShowQuitSummary = true
      end
    end
    if bShowQuitSummary then
    end
  end
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultPrimary)
end

-- Original source @SandBoxMapView.lua, lines 164-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_OnQuitActionHD]
SandBoxMapView.OnQuitActionHD = function(self)
  if TeamSvr:IsMatching() then
    TeamSvr:SendCancelMatching()
  end
  if TeamSvr:IsCaptial() then
    local targetMatchMode = {
      Server.GameModeServer:GetUnknownGameMode()
    }
    TeamSvr:AsyncChangeTeamMatchMode(TeamSvr:GetTeamID(), targetMatchMode, TeamSvr:GetAutoMatchTeamMates()):Then(SafeCallBack(function()
      Module.CommonBar:ChangeStackUITab(UIName2ID.SandBoxMapView, function()
        Module.SandBoxMap:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow)
      end)
    end, self))
    return
  elseif not TeamSvr:IsInTeam() then
    gameModeServer:ResetMatchMode()
  else
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.GamePlayNotOpen)
  end
  Module.CommonBar:ChangeStackUITab(UIName2ID.SandBoxMapView, function()
    Module.SandBoxMap:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow)
  end)
end

-- Original source @SandBoxMapView.lua, lines 196-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnInitExtraData]
SandBoxMapView.OnInitExtraData = function(self, enterFrom, targetType, data, bIsBoss, needDownload)
  loginfo("SandBoxMapView:OnInitExtraData", "enterFrom", enterFrom, "targetType", targetType, "data", data, "bIsBoss", bIsBoss, "needDownload", needDownload)
  self._enterFrom = enterFrom
  self._targetType = targetType
  self._data = data
  self._bIsBoss = bIsBoss
  self._needDownload = needDownload
end

-- Original source @SandBoxMapView.lua, lines 205-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnOpen]
SandBoxMapView.OnOpen = function(self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnMatchModeSelected, self.OnMatchModeSelected, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnSOLValueModeSelected, self.OnSOLValueModeSelected, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtChangeInvalidate, self.ChangeInvalidate, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtOnCalling, self.Calling, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtOnBTFCalling, self.BTFCalling, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnArenaConfirm, self.OnArenaConfirmBtnClick, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnSOLChallengeConfirm, self.OnConfirmBtnClick, self)
  self._updatePassTime = 1
  self._perMinuteFetchDataTime = 0
  self.stayTime = 0
  self.bReportLog = false
end

-- Original source @SandBoxMapView.lua, lines 219-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnSOLValueModeSelected]
SandBoxMapView.OnSOLValueModeSelected = function(self, showTask, questList, mapId, bIsBoss, weeklyList)
  loginfo(string.format("[SandBoxMapView] show task:%s,questList count=%d,mapId:%s,bIsBoss:%s", tostring(showTask), questList and #questList or -1, tostring(mapId), bIsBoss))
  self:ShowTaskPanel(showTask, questList, mapId, bIsBoss, weeklyList)
end

-- Original source @SandBoxMapView.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnMatchModeSelected]
SandBoxMapView.OnMatchModeSelected = function(self)
end

-- Original source @SandBoxMapView.lua, lines 228-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnMapBoardInfoUpdated]
SandBoxMapView.OnMapBoardInfoUpdated = function(self)
  loginfo("SandBoxMapView:OnMapBoardInfoUpdated()")
  if self._targetIndex ~= -1 then
    self.bNeedDelayRefreshTargetItemLockState = true
  else
    self:RefreshTargetItemLockState()
  end
  if self._targetIndex and self._targetDictCpp[self._targetIndex] and not self._targetDictCpp[self._targetIndex]:CheckIsHide() then
    self._targetDictCpp[self._targetIndex]:RefreshTODTip()
  end
end

-- Original source @SandBoxMapView.lua, lines 248-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:RefreshTargetItemLockState]
SandBoxMapView.RefreshTargetItemLockState = function(self)
  loginfo("[SandBoxMapTargetItem] RefreshTargetItemLockState")
  self.bNeedDelayRefreshTargetItemLockState = false
  for _, target in pairs(self._targetDictCpp or {}) do
    target:RefreshLockState()
  end
  Module.SandBoxMap.Field:StartPlayUnlockAnim()
end

-- Original source @SandBoxMapView.lua, lines 258-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnShow]
SandBoxMapView.OnShow = function(self)
  if IsHD() then
    WidgetUtil.HideFreeAnalogCursor(false)
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
    end
  end
  self.bReportLog = false
  self.startLineTrace = false
  self.hitUIGroup = -1
  self.preHitUIGroup = -1
  LuaTickController:Get():RegisterTick(self)
  if gameModeServer.callingStartTime > 0 then
    gameModeServer.callingCD = os.time() - gameModeServer.callingStartTime
  end
  if 0 < gameModeServer.noConverStartTime then
    gameModeServer.coolingTime = os.time() - gameModeServer.noConverStartTime
  end
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnNavGroupFocusChanged, self._OnNavGroupFocusChanged, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtOnMapBoardInfoUpdated, self.OnMapBoardInfoUpdated, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnReturnMainViewClicked, self.CheckReturnMain, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtOnUnlockAnimFinished, self._PlayUnlockAnim, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtBpCallLuaClick, self.clickTargetItem, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtConversationInsert, self.ConversationInsert, self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtConversationTextSet, self.TextBlockSet, self)
  self._wtVoiceEggPanel:PlayWidgetAnim(self._wtVoiceEggPanel.jing_loop, 1, EUMGSequencePlayMode.Forward, 1, false)
  Module.SandBoxMap.Config.evtConversationTextSet:Invoke(SandBoxMapField.conversationQueue.Text)
  self._wtTargetContainer:SelfHitTestInvisible()
  self:EnteringConversation()
  Module.SandBoxMap.Field:SetEnableLineTrace(true)
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  self:GenerateTabInfo()
  self:InitPanelBySandBoxCtrl()
  self:RegisterTabInfo()

  local function fCallback()
    if isvalid(self) and not hasdestroy(self) then
      self.hDelayShowMapHandler = nil
      self:JumpToTargetMap()
    end
  end

  self.hDelayShowMapHandler = Timer.DelayCall(0.2, fCallback, self)
  Server.QuestServer:GetQuestLineSeasonDataReq()
  local rebirthline = Server.RebornGrowthLineServer:FetchRebornQuestLine()
  if rebirthline then
    Server.ActivityServer:InitSingleActivityInfo(rebirthline.weeklyActivityId, nil, rebirthline._bNeedForceUpdate)
    rebirthline._bNeedForceUpdate = false
  end
end

-- Original source @SandBoxMapView.lua, lines 310-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_HandleInputTypeChanged]
SandBoxMapView.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType == EGPInputType.Gamepad then
    if self._targetIndex ~= -1 then
      self._wtBgBtnHideImage:Visible()
    end
  else
    self._wtBgBtnHideImage:Collapsed()
  end
end

-- Original source @SandBoxMapView.lua, lines 324-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:JumpToTargetMap]
SandBoxMapView.JumpToTargetMap = function(self)
  local topBar = Module.CommonBar:GetTopBarTabGroupWidget(2)
  if topBar then
    topBar:MuteAllTabOriginalSoundNames()
  end
  if self._bNeedJumpMap and self._targetDictCpp[self._jumpIndex] then
    self._targetDictCpp[self._jumpIndex]:OnClickBtnClick()
    self._jumpIndex = -1
  end
  Module.SandBoxMap.Config.evtSandBoxShow:Invoke()
end

-- Original source @SandBoxMapView.lua, lines 338-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:clickTargetItem]
SandBoxMapView.clickTargetItem = function(self, group)
  if 0 <= group and group <= 6 and self._targetDictCpp and self._targetDictCpp[group + 1] then
    self._targetDictCpp[group + 1]:OnClickBtnClick()
  end
end

-- Original source @SandBoxMapView.lua, lines 346-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnShowBegin]
SandBoxMapView.OnShowBegin = function(self)
  if DFHD_LUA == 0 then
    Module.CommonBar:BindPersistentBackHandler(self.OnBackBtnClick, self)
  end
  Module.SandBoxMap.Config.evtSandBoxShowBegin:Invoke()
  if IsHD() then
    self._wtBgBtnHideImage:Collapsed()
  end
end

-- Original source @SandBoxMapView.lua, lines 364-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_PlayUnlockAnim]
SandBoxMapView.PlayUnlockAnim = function(self, entranceIdx)
  if not entranceIdx or entranceIdx == -1 then
    return
  end
  for key, value in pairs(self._targetDictCpp) do
    if not value:CheckIsHide() and entranceIdx == value:GetEntranceIdx() then
      value:PlayUnlockAnim()
      break
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 377-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnBgBtnHovered]
SandBoxMapView.OnBgBtnHovered = function(self)
  self.hitUIGroup = -1
  self.preHitUIGroup = -1
  self.startLineTrace = true
  self._wtBgBtn:SetCursor(1)
end

-- Original source @SandBoxMapView.lua, lines 384-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnBgBtnUnhovered]
SandBoxMapView.OnBgBtnUnhovered = function(self)
  self.startLineTrace = false
end

-- Original source @SandBoxMapView.lua, lines 388-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_OnHandleMouseButtonUpEvent]
SandBoxMapView.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if self._wtSOLMainPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns:IsShow() then
      local mouseEventPos = mouseEvent:GetScreenSpacePosition()
      self._bNeedHideTip = uiIns:CheckNeedHideTipUI(mouseEventPos)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 407-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:InitPanelBySandBoxCtrl]
SandBoxMapView.InitPanelBySandBoxCtrl = function(self, sandBoxCtrl)
  loginfo("[SandBoxMap] InitPanelBySandBoxCtrl!")
  Module.SandBoxMap.Field:InitSandBoxCtrl()
  local bPlayMapInSeq = self:CheckCanPlayMapSeqIn()
  if bPlayMapInSeq then
    if Module.SandBoxMap.Field:GMGetPlayMapInSeq() then
      self._wtTargetMainPanel:PlayEnterMapAnim(true)
      loginfo("[SandBoxMap] InitPanelBySandBoxCtrl PlayMapInSeq")
    else
      self._wtTargetMainPanel:PlayEnterMapAnim(false)
      loginfo("[SandBoxMap] InitPanelBySandBoxCtrl not PlayMapInSeq")
    end
  else
    loginfo("[SandBoxMap] InitPanelBySandBoxCtrl cannot PlayMapInSeq")
    self._wtTargetMainPanel:PlayEnterMapAnim(false)
  end
  self._targetDictCpp = {}
  Module.SandBoxMap.Field:ClearPlayUnlockAnimList()
  self._targetDictCpp = self._wtTargetMainPanel:GetTargetItems()
  for index, cfgID in ipairs(cfgIDList) do
    local worldEntranceCfg = worldEntCfgDataTable[cfgID]
    local newTarget = self._targetDictCpp[index]
    if isvalid(newTarget) then
      newTarget:Init(worldEntranceCfg, index)
    else
      logerror("[SandBoxMap]Get UI item failed:", index - 1)
    end
  end
  Module.SandBoxMap.Field:SetTargetItem(self._targetDictCpp)
  Module.SandBoxMap.Field:StartPlayUnlockAnim()
  self._bNeedJumpMap = false
  self._jumpIndex = -1
  if self._targetType and self._data then
    if self._targetType == MatchGameRule.ArenaGameRule then
      self:SetModeType(Module.SandBoxMap.Config.EModeType.Arena)
      Module.SandBoxMap.Field:SetJumpArenaGameRule(self._targetType)
    elseif self._targetType == MatchGameRule.SOLChallengeRule then
      self:SetModeType(Module.SandBoxMap.Config.EModeType.SOLChallenge)
      Module.SandBoxMap.Field:SetJumpArenaGameRule(self._targetType)
    elseif self._targetType == MatchGameRule.PeakRanksGameRule then
      self:SetModeType(Module.SandBoxMap.Config.EModeType.PeakRank)
      Module.SandBoxMap.Field:SetJumpArenaGameRule(self._targetType)
    else
      for index, cfgID in ipairs(cfgIDList) do
        local worldEntranceCfg = worldEntCfgDataTable[cfgID]
        if worldEntranceCfg and worldEntranceCfg.GameRuleType == self._targetType and Server.GameModeServer:CheckMapIDByEntranceId(worldEntranceCfg.EntranceIdx, self._data, self._bIsBoss) and not Module.SandBoxMap.Field:CheckGroupIsHide(index - 1) and self._targetDictCpp and self._targetDictCpp[index] then
          if self._bIsBoss then
            if Server.GameModeServer:CheckMapIsBossMode(worldEntranceCfg.EntranceIdx, self._data) then
              self:SetModeType(Module.SandBoxMap.Config.EModeType.Boss)
              Module.SandBoxMap.Field:SetJumpMapId(self._data)
              self._bNeedJumpMap = true
              self._jumpIndex = index
              self._wtTargetMainPanel:SetNeedFocusTarget(true, index)
              break
            end
          else
            if worldEntranceCfg.GameRuleType == MatchGameRule.SOLGameRule then
              if Server.GameModeServer:CheckMapIsNightMode(worldEntranceCfg.EntranceIdx, self._data) then
                self:SetModeType(Module.SandBoxMap.Config.EModeType.Night)
              elseif Server.GameModeServer:CheckMapIsFloodMode(worldEntranceCfg.EntranceIdx, self._data) then
                self:SetModeType(Module.SandBoxMap.Config.EModeType.Flood)
              elseif Server.GameModeServer:CheckMapIsPoisonMode(worldEntranceCfg.EntranceIdx, self._data) then
                self:SetModeType(Module.SandBoxMap.Config.EModeType.Poison)
              else
                self:SetModeType(Module.SandBoxMap.Config.EModeType.SOL)
              end
            elseif worldEntranceCfg.GameRuleType == MatchGameRule.RaidGameRule or worldEntranceCfg.GameRuleType == MatchGameRule.PVERaidGameRule then
              self:SetModeType(Module.SandBoxMap.Config.EModeType.Raid)
            end
            Module.SandBoxMap.Field:SetJumpMapId(self._data)
            self._bNeedJumpMap = true
            self._jumpIndex = index
            self._wtTargetMainPanel:SetNeedFocusTarget(true, index)
            break
          end
        end
      end
    end
  else
    loginfo("[SandBoxMap] preTargetindex=", self._preTargetIndex)
  end
end

-- Original source @SandBoxMapView.lua, lines 517-537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:CheckCanPlayMapSeqIn]
SandBoxMapView.CheckCanPlayMapSeqIn = function(self)
  if self._targetType and self._data then
    for index, cfgID in ipairs(cfgIDList) do
      local worldEntranceCfg = worldEntCfgDataTable[cfgID]
      if worldEntranceCfg and worldEntranceCfg.GameRuleType == self._targetType and Server.GameModeServer:CheckMapIDByEntranceId(worldEntranceCfg.EntranceIdx, self._data) and not Module.SandBoxMap.Field:CheckGroupIsHide(index - 1) then
        return false
      end
    end
  elseif self._preTargetIndex ~= -1 and self._targetDictCpp and self._targetDictCpp[self._preTargetIndex] and not Module.SandBoxMap.Field:CheckGroupIsHide(self._preTargetIndex - 1) then
    return false
  end
  return true
end

-- Original source @SandBoxMapView.lua, lines 539-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnSandBoxCtrlInited]
SandBoxMapView.OnSandBoxCtrlInited = function(self, sandBoxCtrl)
  self:InitPanelBySandBoxCtrl(sandBoxCtrl)
end

-- Original source @SandBoxMapView.lua, lines 543-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnHide]
SandBoxMapView.OnHide = function(self)
  loginfo("[SandBoxMap] OnHide")
  self._tabIndex = -1
  self._bNeedSwitchMode = true
  self._bTeamChangeMapSuccess = false
  if not IsHD() then
    local topBar = Module.CommonBar:GetTopBarTabGroupWidget(2)
    if topBar then
      topBar:RevertAllTabOriginalSoundNames()
    end
  else
    Facade.UIManager:RemoveSubUIByParent(self, self._wtImageTabPanel)
    Facade.UIManager:RemoveSubUIByParent(self, self._wtNormalTabPanel)
    self._wtTabs = nil
  end
  if self.hDelayShowMapHandler then
    Timer.CancelDelay(self.hDelayShowMapHandler)
    self.hDelayShowMapHandler = nil
  end
  if self._OnFocusNavGroupReceivedHandle and self._wtNavGroup then
    self._wtNavGroup.OnNavGroupFocusReceivedEvent:Remove(self._OnFocusNavGroupReceivedHandle)
    self._OnFocusNavGroupReceivedHandle = nil
  end
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnGamepadChangeDetected:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  if self._targetIndex ~= -1 and self._targetDictCpp[self._targetIndex] then
    self._targetDictCpp[self._targetIndex]:Reset()
  end
  for _, targetIns in pairs(self._targetDictCpp or {}) do
    targetIns:UnInit()
  end
  self:ShowSOLPanel(false)
  self:ShowRaidPanel(false)
  self:ShowTaskPanel(false)
  self:ShowSafeHousePanel(false)
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtOnNavGroupFocusChanged)
  self:RemoveLuaEvent(Server.GameModeServer.Events.evtOnMapBoardInfoUpdated)
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtSandBoxCtrlInited)
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtOnReturnMainViewClicked)
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtOnUnlockAnimFinished)
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtConversationTextSet)
  LuaTickController:Get():RemoveTick(self)
  self._noConverTimer = 60
  self._preTargetIndex = -1
  self._targetIndex = -1
  self._targetType = nil
  self._data = nil
  Module.SandBoxMap.Field:SetEnableLineTrace(false)
  Module.SandBoxMap.Field:SetSelectGroup(-1)
  Module.SandBoxMap.Field:DestroySandBoxCtrl()
  if self._timerHandler then
    Timer.CancelDelay(self._timerHandler)
    self._timerHandler = nil
  end
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
end

-- Original source @SandBoxMapView.lua, lines 615-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnHideBegin]
SandBoxMapView.OnHideBegin = function(self)
  Module.SandBoxMap.Config.evtSandBoxHideBegin:Invoke()
  if IsHD() then
    Module.SandBoxMap:ClearInputSummries()
    self:ClearNavigationGroups()
  end
end

-- Original source @SandBoxMapView.lua, lines 626-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnClose]
SandBoxMapView.OnClose = function(self)
  self._wtTabs = nil
  self._targetDictCpp = nil
  self:RemoveAllLuaEvent()
  self:ReportLog(0)
  if self._bossReddot then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._bossReddot)
  end
  Facade.UIManager:ClearSubUIByParent(self, self._wtParentCanvas)
  Facade.UIManager:ClearSubUIByParent(self, self._wtArenaSlot)
  Facade.UIManager:ClearSubUIByParent(self, self._wtPeakRankSlot)
end

-- Original source @SandBoxMapView.lua, lines 639-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_OnSandBoxTargetClicked]
SandBoxMapView.OnSandBoxTargetClicked = function(self, index)
  SandBoxMapField.idleTime = 0
  self:OnSwitchTarget(index)
end

-- Original source @SandBoxMapView.lua, lines 649-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ScaleWidget]
SandBoxMapView.ScaleWidget = function(self, index, bHovered)
  if self._targetDictCpp and self._targetDictCpp[index + 1] then
    if bHovered then
      self._targetDictCpp[index + 1]:SetHoveredScale()
      self._wtBgBtn:SetCursor(9)
    else
      self._targetDictCpp[index + 1]:SetUnhoverScale()
      self._wtBgBtn:SetCursor(1)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 661-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:Update]
SandBoxMapView.Update = function(self, dt)
  self.stayTime = self.stayTime + dt
  self._perMinuteFetchDataTime = self._perMinuteFetchDataTime + dt
  if self._perMinuteFetchDataTime > 60 then
    Server.GameModeServer:SendPrepareMapBoard()
    self._perMinuteFetchDataTime = 0
  end
  SandBoxMapField.idleTime = SandBoxMapField.idleTime + dt
  if SandBoxMapField.idleTime > 20 then
    SandBoxMapField.idleTime = 0
    Module.SandBoxMap.Config.evtConversationInsert:Invoke(7, 1)
  end
  if 0 <= gameModeServer.callingCD and gameModeServer.callingCD < self._callingCD then
    gameModeServer.callingCD = gameModeServer.callingCD + dt
  elseif gameModeServer.callingCD >= self._callingCD and SandBoxMapField.conversationQueue.Text == "" then
    gameModeServer.callingCD = -1
    gameModeServer.callingStartTime = 0
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke("")
  end
  if 0 <= gameModeServer.coolingTime and gameModeServer.coolingTime < self._collingAfterNone then
    gameModeServer.coolingTime = gameModeServer.coolingTime + dt
  elseif gameModeServer.coolingTime >= self._collingAfterNone then
    gameModeServer.coolingTime = -1
    gameModeServer.noConverStartTime = 0
    SandBoxMapField.conversationQueue.Text = ""
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke("")
  end
  if SandBoxMapField.conversationQueue.Text == "" then
    self._noConverTimer = self._noConverTimer + dt
  else
    self._noConverTimer = 0
  end
  self._updatePassTime = self._updatePassTime + dt
  if 1 > self._updatePassTime then
    return
  end
  self._updatePassTime = 0
  if self._targetIndex and self._targetDictCpp and self._targetDictCpp[self._targetIndex] then
    self._targetDictCpp[self._targetIndex]:UpdateTOD()
  end
  if Server.GameModeServer:NeedRefreshMapBoardInfo() then
    Server.GameModeServer:SendPrepareMapBoard()
  end
  for key, value in pairs(self._targetDictCpp or {}) do
    if value.UpdateDownloadInfo then
      value:UpdateDownloadInfo(dt)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 730-792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:RefreshPanelByIndex]
SandBoxMapView.RefreshPanelByIndex = function(self, index)
  loginfo("[SandBoxMapView] RefreshPanelByIndex", index)
  self:SignTargetItemClickLog(index)
  if self._targetDictCpp[index] then
    self._targetDictCpp[index]:PlaySelectedAnim()
  end
  self._wtTargetMainPanel:SelectTargetItem(index, self._targetIndex)
  self:ShowTopBarTab(false)
  if DFHD_LUA == 1 then
    Module.CommonBar:BindPersistentBackHandler(self.CheckReturnMain, self, true)
    local actionItem = Module.CommonBar:GetBottomBarItemByActionName("Back")
    if actionItem then
      actionItem:SetDisplayName(Module.SandBoxMap.Config.Loc.BackSelectMapText)
    end
    if WidgetUtil.IsGamepad() then
      self._wtBgBtnHideImage:Visible()
    end
  end
  if index ~= 1 and index ~= -1 then
    if index == 2 then
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(2, 1)
    elseif index == 3 then
      if self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Night then
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(8, 1)
      else
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(2, 2)
      end
    elseif index == 4 then
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(2, 3)
    else
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(2, 4)
    end
  end
  local worldEntranceCfg = worldEntCfgDataTable[cfgIDList[index]]
  if worldEntranceCfg.GameRuleType == MatchGameRule.SOLGameRule then
    self:ShowSafeHousePanel(false)
    self:ShowRaidPanel(false)
    self:ShowSOLPanel(true, index, self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Night, self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Flood, self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Poison, self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Boss)
  elseif worldEntranceCfg.GameRuleType == MatchGameRule.RaidGameRule or worldEntranceCfg.GameRuleType == MatchGameRule.PVERaidGameRule then
    self:ShowSOLPanel(false)
    self:ShowSafeHousePanel(false)
    self:ShowRaidPanel(true, index)
  else
    self:ShowSafeHousePanel(true, index)
    self:ShowRaidPanel(false)
    self:ShowSOLPanel(false)
  end
  local multiType = Module.SandBoxMap.Field:GetCachedMultiType()
  Module.SandBoxMap.Config.evtPostRefreshPanel:Invoke(worldEntranceCfg, index - 1, multiType)
  Module.SandBoxMap.Field:SetEntranceClick(cfgIDList[index])
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SandBox_ClickTarget)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
end

-- Original source @SandBoxMapView.lua, lines 794-806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ShowTopBarTab]
SandBoxMapView.ShowTopBarTab = function(self, bShow)
  bShow = setdefault(bShow, true)
  loginfo("[SandBoxMapView] SetTopBarTabVisible", bShow)
  self:ShowTab(bShow)
  self:SetTopBarVisible(bShow)
end

-- Original source @SandBoxMapView.lua, lines 808-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:SetTopBarVisible]
SandBoxMapView.SetTopBarVisible = function(self, bShow)
  self._bShowTopBar = bShow
end

-- Original source @SandBoxMapView.lua, lines 812-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:GetTopBarVisible]
SandBoxMapView.GetTopBarVisible = function(self)
  return self._bShowTopBar
end

-- Original source @SandBoxMapView.lua, lines 816-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:NavigationSetTopBar]
SandBoxMapView.NavigationSetTopBar = function(self, modeType)
  loginfo("[SandBoxMapView] NavigationSetTopBar", modeType)
  local tabIndex = 1
  for key, value in pairs(self._tabTypeList) do
    if value == modeType then
      tabIndex = key
    end
  end
  self:_OnClickTab(tabIndex)
end

-- Original source @SandBoxMapView.lua, lines 827-932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnSwitchTarget]
SandBoxMapView.OnSwitchTarget = function(self, index)
  loginfo("[SandBoxMapView] OnSwitchTarget", index)
  local bCanOpenDetail = true
  if index == self._targetIndex then
    loginfo("[SandBoxMapView] OnSwitchTarget no need switch")
    return
  elseif index ~= -1 then
    local config = Module.SandBoxMap.Config
    if self._targetDictCpp[index] then
      local modeType = self._targetDictCpp[index]:GetModeType()
      if modeType ~= config.EModeType.SafeHouse and modeType ~= config.EModeType.Arena and modeType ~= config.EModeType.SOLChallenge and modeType ~= config.EModeType.PeakRank then
        if self._bNeedJumpMap then
          self._bNeedJumpMap = false
          self:SetModeType(modeType)
          self:NavigationSetTopBar(modeType)
        elseif self._curModeType then
          if modeType ~= self._curModeType then
            bCanOpenDetail = false
            self:SetModeType(modeType)
            self:NavigationSetTopBar(modeType)
          end
        else
          modeType = self._tabTypeList[1]
          self:SetModeType(modeType)
          self:NavigationSetTopBar(modeType)
        end
      end
    end
  end
  if index ~= -1 and bCanOpenDetail then
    local worldEntranceCfg = worldEntCfgDataTable[cfgIDList[index]]
    if worldEntranceCfg.EntranceIdx ~= 0 then
      local lockReason = Server.GameModeServer:GetWorldntranceLockState(worldEntranceCfg.EntranceIdx, self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Night, self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Flood, self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Poison, self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Boss)
      if lockReason == MapBoardLockReason.MapClose then
        Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotOpen)
        return
      end
    end
  end
  if index == -1 then
    Module.SandBoxMap.Field:SetSelectGroup(index)
    if DFHD_LUA == 1 then
      Module.CommonBar:BindPersistentBackHandler(nil)
      local actionItem = Module.CommonBar:GetBottomBarItemByActionName("Back")
      if actionItem then
        actionItem:ResetDisplayName()
      end
      self._wtBgBtnHideImage:Collapsed()
    end
  elseif bCanOpenDetail then
    Module.SandBoxMap.Field:SetSelectGroup(index - 1)
  else
    Module.SandBoxMap.Field:SetSelectGroup(-1)
  end
  if self._targetIndex ~= -1 and self._targetDictCpp[self._targetIndex] then
    self._targetDictCpp[self._targetIndex]:Reset(index ~= -1)
  end
  if index == -1 or not bCanOpenDetail then
    self._wtTargetMainPanel:UnselectTargetItem(self._targetIndex)
    self._bNeedSwitchMode = index ~= -1
    self:ShowTopBarTab(true)
    self:ShowSafeHousePanel(false)
    self:ShowTaskPanel(false)
    self:ShowSOLPanel(false)
    self:ShowRaidPanel(false)
    if self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Boss then
      self:ShowBossTask(true)
    end
    if self.bNeedDelayRefreshTargetItemLockState then
      self:RefreshTargetItemLockState()
    end
  else
    self:RefreshPanelByIndex(index)
    if self:GetCurModeType() == Module.SandBoxMap.Config.EModeType.Boss then
      self:ShowBossTask(false)
    end
  end
  self._preTargetIndex = self._targetIndex
  if bCanOpenDetail then
    self._targetIndex = index
  else
    self._targetIndex = -1
  end
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @SandBoxMapView.lua, lines 934-948.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:FocusTaskPanel]
SandBoxMapView.FocusTaskPanel = function(self)
  loginfo("SandBoxMap:FocusTaskPanel")
  if self._wtSOLTaskInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTaskPanel, self._wtSOLTaskInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTaskPanel, self._wtSOLTaskInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns:CheckIsShowTask() then
      self:FocusSOLMainPanel(false)
      uiIns:FocusTask(true)
      loginfo("SandBoxMap:FocusTaskPanel bind back")
      if not self._hCancelFocusTaskActionHandler then
        self._hCancelFocusTaskActionHandler = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self.CancelFocusTaskPanel, self, EDisplayInputActionPriority.UI_Stack)
      end
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 950-965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:CancelFocusTaskPanel]
SandBoxMapView.CancelFocusTaskPanel = function(self)
  loginfo("SandBoxMap:FocusTaskPanel CancelFocusTaskPanel")
  if self._wtSOLTaskInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTaskPanel, self._wtSOLTaskInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTaskPanel, self._wtSOLTaskInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns:CheckIsShowTask() then
      self:FocusSOLMainPanel(true)
      uiIns:FocusTask(false)
      if self._hCancelFocusTaskActionHandler then
        self:RemoveInputActionBinding(self._hCancelFocusTaskActionHandler)
        self._hCancelFocusTaskActionHandler = nil
      end
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 967-976.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:FocusSOLMainPanel]
SandBoxMapView.FocusSOLMainPanel = function(self, bFocus)
  loginfo("StrategicSelectionSOLActionFile:FocusSOLMainPanel", bFocus)
  if self._wtSOLMainPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns:IsShow() then
      uiIns:FocusPanel(bFocus)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 978-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ShowTaskPanel]
SandBoxMapView.ShowTaskPanel = function(self, bShow, questList, mapId, bIsBoss, weeklyList)
  bShow = setdefault(bShow, true)
  loginfo("[SandBoxMap] ShowTask:", bShow, mapId, bIsBoss)
  if bShow then
    if not self._hFocusTaskActionHandler then
      self._hFocusTaskActionHandler = self:AddInputActionBinding("FocusSandBoxTask", EInputEvent.IE_Pressed, self.FocusTaskPanel, self, EDisplayInputActionPriority.UI_Stack)
    end
    if self._wtSOLTaskInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTaskPanel, self._wtSOLTaskInsId) then
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTaskPanel, self._wtSOLTaskInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:RefreshQuests(questList, mapId, bIsBoss, weeklyList)
        uiIns:PlayInAnim()
      end
    else
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SandBoxTaskPanel, self._wtParentCanvas)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        local Anchors = import("Anchors")()
        Anchors.Minimum = FVector2D(0, 0)
        Anchors.Maximum = FVector2D(0, 0)
        uiIns.Slot:SetAnchors(Anchors)
        uiIns.Slot:SetSize(FVector2D(733, 361))
        uiIns.Slot:SetAutoSize(true)
        uiIns.Slot:SetZOrder(1)
        if DFHD_LUA == 1 then
          uiIns.Slot:SetPosition(FVector2D(176, 308))
        else
          uiIns.Slot:SetPosition(FVector2D(32, 141))
        end
        uiIns.Slot:SetAlignment(FVector2D(0, 0))
        self._wtSOLTaskInsId = instanceId
        uiIns:RefreshQuests(questList, mapId, bIsBoss, weeklyList)
        uiIns:PlayInAnim()
      end
    end
  else
    if self._wtSOLTaskInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTaskPanel, self._wtSOLTaskInsId) then
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTaskPanel, self._wtSOLTaskInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns and uiIns:CheckIsShowTask() then
        uiIns:PlayOutAnim()
      end
    end
    if self._hFocusTaskActionHandler then
      self:RemoveInputActionBinding(self._hFocusTaskActionHandler)
      self._hFocusTaskActionHandler = nil
    end
    if self._hCancelFocusTaskActionHandler then
      self:RemoveInputActionBinding(self._hCancelFocusTaskActionHandler)
      self._hCancelFocusTaskActionHandler = nil
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1034-1078.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ShowSafeHousePanel]
SandBoxMapView.ShowSafeHousePanel = function(self, bShow, index)
  bShow = setdefault(bShow, true)
  loginfo("[SandBoxMap] ShowSafeHousePanel:", bShow, index)
  if bShow then
    local worldEntranceCfg = worldEntCfgDataTable[cfgIDList[index]]
    if self._wtTargetDetailInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTargetDetailPanel, self._wtTargetDetailInsId) then
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTargetDetailPanel, self._wtTargetDetailInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:Refresh(worldEntranceCfg, index - 1)
        uiIns:Show()
      end
    else
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SandBoxTargetDetailPanel, self._wtParentCanvas)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        self._wtTargetDetailInsId = instanceId
        local Anchors = import("Anchors")()
        Anchors.Minimum = FVector2D(1, 0)
        Anchors.Maximum = FVector2D(1, 0)
        uiIns.Slot:SetAnchors(Anchors)
        uiIns.Slot:SetSize(FVector2D(100, 30))
        uiIns.Slot:SetAutoSize(true)
        if DFHD_LUA == 1 then
          uiIns.Slot:SetPosition(FVector2D(-176, 308))
        else
          uiIns.Slot:SetPosition(FVector2D(-33, 143))
        end
        uiIns.Slot:SetAlignment(FVector2D(1, 0))
        uiIns:Refresh(worldEntranceCfg, index - 1)
        uiIns:SetDrawLineWidget(self._wtTargetContainer)
      end
    end
    self._wtTargetMainPanel:FocusPanel(false)
  elseif self._wtTargetDetailInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTargetDetailPanel, self._wtTargetDetailInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTargetDetailPanel, self._wtTargetDetailInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns:IsShow() then
      uiIns:Hide()
      self._wtTargetMainPanel:FocusPanel(true)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1080-1137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ShowSOLPanel]
SandBoxMapView.ShowSOLPanel = function(self, bShow, index, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  bShow = setdefault(bShow, true)
  loginfo("[SandBoxMap] ShowSOLPanel:", bShow, index, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if bShow then
    local worldEntranceCfg = worldEntCfgDataTable[cfgIDList[index]]
    if self._wtSOLMainPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId) then
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        if uiIns:IsShow() then
          uiIns:FocusPanel(false)
        else
          uiIns:PlayInAnim()
        end
        uiIns:Refresh(worldEntranceCfg, index - 1, self._needDownload, bIsNight, bIsFlood, bIsPoison, bIsBoss)
        uiIns:FocusPanel(true)
      end
    else
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtParentCanvas)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        self._wtSOLMainPanelInsId = instanceId
        local Anchors = import("Anchors")()
        Anchors.Minimum = FVector2D(1, 0)
        Anchors.Maximum = FVector2D(1, 0)
        uiIns.Slot:SetAnchors(Anchors)
        if DFHD_LUA == 1 then
          uiIns.Slot:SetSize(FVector2D(3840, 2160))
          uiIns.Slot:SetPosition(FVector2D(0, 0))
        else
          uiIns.Slot:SetSize(FVector2D(2560, 1440))
          uiIns.Slot:SetPosition(FVector2D(143, -165))
        end
        uiIns.Slot:SetAlignment(FVector2D(1, 0))
        uiIns:BindConfirmEvent(self.OnConfirmBtnClick, self)
        uiIns:SetDrawLineWidget(self._wtTargetContainer)
        uiIns:PlayInAnim()
        uiIns:Refresh(worldEntranceCfg, index - 1, self._needDownload, bIsNight, bIsFlood, bIsPoison, bIsBoss)
        uiIns:FocusPanel(true)
      end
    end
    self._wtTargetMainPanel:FocusPanel(false)
  elseif self._wtSOLMainPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns:IsShow() then
      uiIns:PlayOutAnim()
      uiIns:FocusPanel(false)
      self._wtTargetMainPanel:FocusPanel(true)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1139-1185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ShowRaidPanel]
SandBoxMapView.ShowRaidPanel = function(self, bShow, index)
  bShow = setdefault(bShow, true)
  loginfo("[SandBoxMap] ShowRaidPanel:", bShow, index)
  if bShow then
    local worldEntranceCfg = worldEntCfgDataTable[cfgIDList[index]]
    if self._wtRaidPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapRaidPanel, self._wtRaidPanelInsId) then
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapRaidPanel, self._wtRaidPanelInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:Refresh(worldEntranceCfg, index - 1, self._needDownload)
        uiIns:PlayShowAnim()
      end
    else
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SandBoxMapRaidPanel, self._wtParentCanvas)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        self._wtRaidPanelInsId = instanceId
        local Anchors = import("Anchors")()
        Anchors.Minimum = FVector2D(1, 0)
        Anchors.Maximum = FVector2D(1, 0)
        uiIns.Slot:SetAnchors(Anchors)
        uiIns.Slot:SetSize(FVector2D(100, 30))
        uiIns.Slot:SetAutoSize(true)
        if DFHD_LUA == 1 then
          uiIns.Slot:SetPosition(FVector2D(-176, 308))
        else
          uiIns.Slot:SetPosition(FVector2D(-33, 143))
        end
        uiIns.Slot:SetAlignment(FVector2D(1, 0))
        uiIns:BindClickEvent(self.OnConfirmBtnClick, self)
        uiIns:SetDrawLineWidget(self._wtTargetContainer)
        uiIns:Refresh(worldEntranceCfg, index - 1, self._needDownload)
        uiIns:PlayShowAnim()
      end
    end
    self._wtTargetMainPanel:FocusPanel(false)
  elseif self._wtRaidPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapRaidPanel, self._wtRaidPanelInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapRaidPanel, self._wtRaidPanelInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns:IsShow() then
      uiIns:PlayOutAnim()
      self._wtTargetMainPanel:FocusPanel(true)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1187-1205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:SignTargetItemClickLog]
SandBoxMapView.SignTargetItemClickLog = function(self, index)
  if index == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapSafeHousePoint)
  elseif index == 1 then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapForrestPoint)
  elseif index == 2 then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapDabaPoint)
  elseif index == 3 then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapSpaceCityPoint)
  elseif index == 4 then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapSnakePoint)
  elseif index == 5 then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapBaKeShiPoint)
  elseif index == 6 then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapWaPoint)
  elseif index == 7 then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapPorisonPoint)
  end
end

-- Original source @SandBoxMapView.lua, lines 1207-1212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_DoBack]
SandBoxMapView.DoBack = function(self, forceStop)
  loginfo("[SandBoxMap] _DoBack")
  self._wtTargetContainer:SelfHitTestInvisible()
  self:OnSwitchTarget(-1)
end

-- Original source @SandBoxMapView.lua, lines 1214-1218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_OnClickBossTask]
SandBoxMapView.OnClickBossTask = function(self)
  loginfo("[SandBoxMap] _OnClickBossTask")
  Module.RebornGrowthLine:ShowMainPanel()
  LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapBossTask)
end

-- Original source @SandBoxMapView.lua, lines 1221-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnBgBtnClick]
SandBoxMapView.OnBgBtnClick = function(self)
  SandBoxMapField.IdleTime = 0
  loginfo("[SandBoxMap] OnBgBtnClick")
  if self:CheckCanReturnBack(true) then
    self:_DoBack()
  end
end

-- Original source @SandBoxMapView.lua, lines 1230-1238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnBackBtnClick]
SandBoxMapView.OnBackBtnClick = function(self)
  if self:CheckCanReturnBack() then
    if self._targetIndex == -1 then
      Facade.UIManager:PopStackUI()
    else
      self:_DoBack()
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1241-1245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:CheckReturnMain]
SandBoxMapView.CheckReturnMain = function(self, forceStop)
  if self:CheckCanReturnBack(false) then
    self:_DoBack(forceStop)
  end
end

-- Original source @SandBoxMapView.lua, lines 1247-1294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:CheckCanReturnBack]
SandBoxMapView.CheckCanReturnBack = function(self, bNeedCheck3DUI)
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    logerror("[SandBoxMap] Is In StartGame return false")
    return false
  end
  SandBoxMapField.IdleTime = 0
  SandBoxMapField.idleTime = 0
  if Module.ItemDetail:GetPrizeStatus() then
    logerror("[SandBoxMap] Is In GetPrizeStatus return false")
    return false
  end
  if Module.ItemDetail:IsExistTipsUI() then
    Module.ItemDetail:CloseAllPopUI()
    logerror("[SandBoxMap] Is In ExistTipsUI return false")
    local bNumError, bFlagError = Module.ItemDetail:IsExistTipsUIDeBug()
    logerror("[SandBoxMap] Is In ExistTipsUI return false, Module.ItemDetail:IsExistTipsUIDeBug(), bNumError = ", bNumError, ", bFlagError = ", bFlagError)
    return false
  end
  if self._bNeedHideTip then
    logerror("[SandBoxMap] Is In TipIsOnOpen return false")
    self._bNeedHideTip = false
    return false
  elseif WidgetUtil.IsGamepad() and self._wtSOLMainPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns and uiIns:IsShow() and uiIns:CheckTipIsOnOpen(true) then
      logerror("[SandBoxMap] Is In TipIsOnOpen return false by gamepad")
      return false
    end
  end
  if Module.SandBoxMap.Field.bGuideDisableSelectMode then
    logerror("[SandBoxMap] Is In bGuideDisableSelectMode return false")
    return false
  end
  loginfo("[SandBoxMap] CheckCanReturnBack return true")
  return true
end

-- Original source @SandBoxMapView.lua, lines 1296-1361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnConfirmBtnClick]
SandBoxMapView.OnConfirmBtnClick = function(self)
  loginfo("[SandBoxMap] OnConfirmBtnClick")
  self:PlayAnimation(self.WBP_StrategicSelectionMain_Change, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  SandBoxMapField.idleTime = 0
  if DFHD_LUA == 1 then
    Module.IrisSafeHouse:SetPreparedOnceFlag()
  end
  local targetMatchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
  local matchMode = Server.GameModeServer:GetMatchMode()
  local bCurIsSOLChallenge = Server.GameModeServer:CheckMatchModeIsSOLChallenge(targetMatchMode)
  if bCurIsSOLChallenge then
    if not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      self._bNeedChangeFlow = true
    else
      self._bNeedChangeFlow = false
    end
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self._bNeedChangeFlow = true
  else
    self._bNeedChangeFlow = false
  end
  if matchMode and targetMatchMode.game_rule == matchMode.game_rule and Server.GameModeServer:CheckMatchModeIsBossMode(targetMatchMode) == Server.GameModeServer:CheckMatchModeIsBossMode() then
    if targetMatchMode.game_rule == MatchGameRule.SOLGameRule then
      if matchMode.sub_mode >= MatchSubMode.SOLPMC and matchMode.sub_mode <= MatchSubMode.ExtremeHighYieldSOLPMC then
        if targetMatchMode.sub_mode >= MatchSubMode.SOLPMC and targetMatchMode.sub_mode <= MatchSubMode.ExtremeHighYieldSOLPMC then
          Server.GameModeServer:SetNeedPlayChangeModeAnim(false)
        else
          Server.GameModeServer:SetNeedPlayChangeModeAnim(true)
        end
      elseif targetMatchMode.sub_mode >= MatchSubMode.SOLNight and targetMatchMode.sub_mode <= MatchSubMode.ExtremeHighYieldSOLNight then
        Server.GameModeServer:SetNeedPlayChangeModeAnim(false)
      else
        Server.GameModeServer:SetNeedPlayChangeModeAnim(true)
      end
    else
      Server.GameModeServer:SetNeedPlayChangeModeAnim(false)
    end
  else
    Server.GameModeServer:SetNeedPlayChangeModeAnim(true)
  end
  self._bTeamChangeMapSuccess = false
  if TeamSvr:IsCaptial() then
    TeamSvr:AsyncChangeTeamMatchMode(TeamSvr:GetTeamID(), {targetMatchMode}, TeamSvr:GetAutoMatchTeamMates()):Then(SafeCallBack(self.ExecSuccessCloseFlow, self), SafeCallBack(self.ExecFailedCloseFlow, self))
  elseif not TeamSvr:IsInTeam() then
    gameModeServer:SetMatchID(0)
    gameModeServer:SetMatchMode(targetMatchMode)
    gameModeServer:SetMatchModes({targetMatchMode})
    self:ExecCloseFlow()
  elseif Server.GameModeServer:CheckMatchModeIsBossMode(targetMatchMode) then
    self:ExecCloseFlow()
  else
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.GamePlayNotOpen)
  end
end

-- Original source @SandBoxMapView.lua, lines 1363-1367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ExecSuccessCloseFlow]
SandBoxMapView.ExecSuccessCloseFlow = function(self)
  loginfo("[SandBoxMap] ExecSuccessCloseFlow")
  self._bTeamChangeMapSuccess = true
  self:ExecCloseFlow()
end

-- Original source @SandBoxMapView.lua, lines 1369-1373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ExecFailedCloseFlow]
SandBoxMapView.ExecFailedCloseFlow = function(self)
  loginfo("[SandBoxMap] ExecFailedCloseFlow")
  self._bTeamChangeMapSuccess = false
  self:ExecCloseFlow()
end

-- Original source @SandBoxMapView.lua, lines 1375-1422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ExecCloseFlow]
SandBoxMapView.ExecCloseFlow = function(self)
  loginfo("[SandBoxMap] ExecCloseFlow")
  if not self._bNeedChangeFlow then
    if self._enterFrom == Module.SandBoxMap.Config.EEnterFrom.PrepareFlow and not Module.ArmedForce:HasOutfitFlowFlag() then
      self:ReportLog()
      Module.SandBoxMap.Config.evtConfrimTarget:Invoke()
      if DFHD_LUA == 1 then
        Module.LobbyDisplay:SetChangeTabState(true)
        Module.CommonBar:ChangeStackUITab(UIName2ID.AssemblyHDMainPanel, function()
          Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.PrepareFlow)
        end)
        Module.LobbyDisplay:SetChangeTabState(false)
      else
        Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.PrepareFlow)
      end
      self._targetIndex = -1
    elseif DFHD_LUA == 1 then
      Module.IrisSafeHouse:JumpToMainPanelHD()
    else
      Facade.UIManager:CloseUI(self)
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
    end
  elseif not Server.TeamServer:IsInTeam() or self._bTeamChangeMapSuccess then
    self:ReportLog()
    Module.SandBoxMap.Config.evtConfrimTarget:Invoke()
    Module.ArmedForce:ClearOutfitFlowFlag()
    local targetMatchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
    if Server.GameModeServer:CheckMatchModeIsSOLChallenge(targetMatchMode) then
      Module.SandBoxMap:SetNeedJumpToArmedForce(false)
    else
      Module.SandBoxMap:SetNeedJumpToArmedForce(true)
    end
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @SandBoxMapView.lua, lines 1425-1501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnArenaConfirmBtnClick]
SandBoxMapView.OnArenaConfirmBtnClick = function(self, bCloseSandBoxMap)
  bCloseSandBoxMap = setdefault(bCloseSandBoxMap, true)
  loginfo("[SandBoxMap] OnArenaConfirmBtnClick", bCloseSandBoxMap)
  self:PlayAnimation(self.WBP_StrategicSelectionMain_Change, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  SandBoxMapField.idleTime = 0
  if Module.SandBoxMap.Field.flagInGuideOnlyUnlockOneMap then
    local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.canSelectMap)
    if specGuideItemInfo then
      local bCanSelect = false
      local targetMatchModes = Module.SandBoxMap.Field:GetArenaMatchModes()
      local mapId = targetMatchModes[1].map_id
      for _, matchModeId in ipairs(specGuideItemInfo) do
        if tonumber(matchModeId) == mapId then
          bCanSelect = true
          break
        end
      end
      if not bCanSelect then
        Module.CommonTips:ShowSimpleTip(Module.Guide.Config.Loc.onlyCanSelectOneMap)
        return
      end
    end
  end
  if Server.AccountServer:IsInTeam() and TeamSvr:IsCaptial() == false then
    LuaGlobalEvents.evtServerShowTip:Invoke(Module.GameMode.Config.Loc.OnlyTeamLeaderCanChoseMode)
    return
  elseif Server.MatchServer:GetIsMatching() then
    LuaGlobalEvents.evtServerShowTip:Invoke(NSLOCTEXT("SandBoxMapModule", "Lua_SandBoxMapView_CantSwitch", "匹配中，不能选择地图"))
    return
  end
  if DFHD_LUA == 1 then
    Module.IrisSafeHouse:SetPreparedOnceFlag()
  end
  self._bTeamChangeMapSuccess = false
  self._bNeedChangeFlow = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  local targetMatchModes = Module.SandBoxMap.Field:GetArenaMatchModes()
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode and targetMatchModes[1] and targetMatchModes[1].game_rule == matchMode.game_rule then
    Server.GameModeServer:SetNeedPlayChangeModeAnim(false)
  else
    Server.GameModeServer:SetNeedPlayChangeModeAnim(true)
  end
  if bCloseSandBoxMap then
    if TeamSvr:IsCaptial() then
      TeamSvr:AsyncChangeTeamMatchMode(TeamSvr:GetTeamID(), targetMatchModes, TeamSvr:GetAutoMatchTeamMates()):Then(SafeCallBack(self.ExecArenaSuccessCloseFlow, self), SafeCallBack(self.ExecArenaFailedCloseFlow, self))
    elseif not TeamSvr:IsInTeam() then
      gameModeServer:SetMatchID(0)
      gameModeServer:SetMatchMode(targetMatchModes[1])
      gameModeServer:SetMatchModes(targetMatchModes)
      self:ExecArenaCloseFlow()
    else
      Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.GamePlayNotOpen)
    end
  elseif TeamSvr:IsCaptial() then
    TeamSvr:AsyncChangeTeamMatchMode(TeamSvr:GetTeamID(), targetMatchModes, TeamSvr:GetAutoMatchTeamMates())
  elseif not TeamSvr:IsInTeam() then
    gameModeServer:SetMatchID(0)
    gameModeServer:SetMatchMode(targetMatchModes[1])
    gameModeServer:SetMatchModes(targetMatchModes)
  else
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.GamePlayNotOpen)
  end
end

-- Original source @SandBoxMapView.lua, lines 1503-1507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ExecArenaSuccessCloseFlow]
SandBoxMapView.ExecArenaSuccessCloseFlow = function(self)
  loginfo("[SandBoxMap] ExecArenaSuccessCloseFlow")
  self._bTeamChangeMapSuccess = true
  self:ExecArenaCloseFlow()
end

-- Original source @SandBoxMapView.lua, lines 1509-1513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ExecArenaFailedCloseFlow]
SandBoxMapView.ExecArenaFailedCloseFlow = function(self)
  loginfo("[SandBoxMap] ExecArenaFailedCloseFlow")
  self._bTeamChangeMapSuccess = false
  self:ExecArenaCloseFlow()
end

-- Original source @SandBoxMapView.lua, lines 1516-1539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ExecArenaCloseFlow]
SandBoxMapView.ExecArenaCloseFlow = function(self)
  loginfo("[SandBoxMap] ExecArenaCloseFlow")
  self._targetIndex = -1
  Module.SandBoxMap:SetNeedJumpToArmedForce(false)
  if not self._bNeedChangeFlow then
    self:ReportLog()
    Module.SandBoxMap.Config.evtConfrimTarget:Invoke()
    if DFHD_LUA == 1 then
      Module.IrisSafeHouse:JumpToMainPanelHD()
    else
      Facade.UIManager:CloseUI(self)
      Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
    end
  elseif not Server.TeamServer:IsInTeam() or self._bTeamChangeMapSuccess then
    self:ReportLog()
    Module.SandBoxMap.Config.evtConfrimTarget:Invoke()
    Module.ArmedForce:ClearOutfitFlowFlag()
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @SandBoxMapView.lua, lines 1541-1547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnCloseBtnClick]
SandBoxMapView.OnCloseBtnClick = function(self)
  if self._targetIndex ~= -1 then
    self:OnSwitchTarget(-1)
  else
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @SandBoxMapView.lua, lines 1549-1567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_CanEnterMap]
SandBoxMapView.CanEnterMap = function(self, mapBoardInfo)
  local lockReason = mapBoardInfo.LockReason
  if lockReason == MapBoardLockReason.MapOpen then
    return true
  end
  if lockReason == MapBoardLockReason.MapClose then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapTempClose)
    return false
  end
  if lockReason == MapBoardLockReason.MapLockByOpenTime then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotInOpenTime)
    return false
  end
  if lockReason == MapBoardLockReason.MapLock then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MapNotMeetCondition)
    return false
  end
  return false
end

-- Original source @SandBoxMapView.lua, lines 1569-1591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnNativePaint]
SandBoxMapView.OnNativePaint = function(self, context)
  if self._wtSOLMainPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapSOLMainPanel, self._wtSOLMainPanelInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:DrawLine(context, self._targetIndex and self._targetDictCpp[self._targetIndex] and self._targetDictCpp[self._targetIndex]:GetAnchorIcon())
    end
  end
  if self._wtRaidPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapRaidPanel, self._wtRaidPanelInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapRaidPanel, self._wtRaidPanelInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:DrawLine(context, self._targetIndex and self._targetDictCpp[self._targetIndex] and self._targetDictCpp[self._targetIndex]:GetAnchorIcon())
    end
  end
  if self._wtTargetDetailInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTargetDetailPanel, self._wtTargetDetailInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxTargetDetailPanel, self._wtTargetDetailInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:DrawLine(context, self._targetIndex and self._targetDictCpp[self._targetIndex] and self._targetDictCpp[self._targetIndex]:GetAnchorIcon())
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1593-1595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ChangeInvalidate]
SandBoxMapView.ChangeInvalidate = function(self, reason)
  self:LuaCallInvalidate(reason)
end

-- Original source @SandBoxMapView.lua, lines 1597-1610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ConversationInsert]
SandBoxMapView.ConversationInsert = function(self, time, subTime)
  if SandBoxMapField.conversationQueue.Text ~= "" then
    return
  end
  if gameModeServer.coolingTime >= 0 and time ~= 4 then
    return
  end
  SandBoxConversationPlay.ConversationPlayMain(time, subTime, Module.SandBoxMap.Config.ConversationTxtStyle.SandBoxStyle)
  local text = SandBoxMapField.conversationQueue.Text
  SandBoxConversationPlay.ConversationPlay()
end

-- Original source @SandBoxMapView.lua, lines 1613-1641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:CallingBtnClick]
SandBoxMapView.CallingBtnClick = function(self)
  LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapCalling)
  SandBoxMapField.idleTime = 0
  if 0 < gameModeServer.callingCD then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.Calling_CD)
    return
  end
  if SandBoxMapField.conversationQueue.Text ~= "" then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.Speaking_CD)
    return
  elseif gameModeServer.callingCD == -1 then
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_Calling)
    gameModeServer.callingCD = 0
    gameModeServer.callingStartTime = os.time()
    local bNoConversation
    if self._noConverTimer >= self._noConverMaxTime then
      bNoConversation = true
    else
      bNoConversation = false
    end
    self._timerHandler = Timer.DelayCall(1.5, function()
      gameModeServer:SendReqToServer(bNoConversation)
    end)
  else
    return
  end
end

-- Original source @SandBoxMapView.lua, lines 1644-1674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:BTFCalling]
SandBoxMapView.BTFCalling = function(self, voiceID)
  if voiceID == 1001 then
    Facade.SoundManager:PlayUIAudioEvent("UI_Radio_Start")
    self._response = true
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_PatchTh)
    self._timerHandler = Timer.DelayCall(1.5, function()
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(4, 6)
    end)
  elseif voiceID == 1002 then
    Facade.SoundManager:PlayUIAudioEvent("UI_Radio_Start")
    self._response = true
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_PatchTh)
    self._timerHandler = Timer.DelayCall(1.5, function()
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(4, 7)
    end)
  elseif voiceID == 1003 then
    Facade.SoundManager:PlayUIAudioEvent("UI_Radio_Start")
    self._response = true
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_PatchTh)
    self._timerHandler = Timer.DelayCall(1.5, function()
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(4, 8)
    end)
  else
    Facade.SoundManager:PlayUIAudioEvent("UI_Radio_Fail")
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_None)
    gameModeServer.noConverStartTime = os.time()
    gameModeServer.coolingTime = 0
  end
end

-- Original source @SandBoxMapView.lua, lines 1676-1716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:Calling]
SandBoxMapView.Calling = function(self, caseType)
  if caseType == 1 then
    Facade.SoundManager:PlayUIAudioEvent("UI_Radio_Fail")
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_None)
    gameModeServer.noConverStartTime = os.time()
    gameModeServer.coolingTime = 0
  elseif caseType == 2 then
    Facade.SoundManager:PlayUIAudioEvent("UI_Radio_Start")
    self._response = true
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_PatchTh)
    self._timerHandler = Timer.DelayCall(1.5, function()
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(4, 2)
    end)
  elseif caseType == 4 then
    Facade.SoundManager:PlayUIAudioEvent("UI_Radio_Start")
    self._response = true
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_PatchTh)
    self._timerHandler = Timer.DelayCall(1.5, function()
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(4, 4)
    end)
  elseif caseType == 5 then
    Facade.SoundManager:PlayUIAudioEvent("UI_Radio_Start")
    self._response = true
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_PatchTh)
    self._timerHandler = Timer.DelayCall(1.5, function()
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(4, 5)
    end)
  else
    Facade.SoundManager:PlayUIAudioEvent("UI_Radio_Start")
    self._response = true
    Module.SandBoxMap.Config.evtConversationTextSet:Invoke(Loc.Connecting_PatchTh)
    self._timerHandler = Timer.DelayCall(1.5, function()
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(4, 3)
    end)
  end
end

-- Original source @SandBoxMapView.lua, lines 1718-1761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:EnteringConversation]
SandBoxMapView.EnteringConversation = function(self)
  if next(gameModeServer.unPlayedConversation) == nil then
    SandBoxConversationPlay:GetAllUnPlayed()
    Module.SandBoxMap.Config.evtConversationInsert:Invoke(1, 1)
  else
    local _data = Server.SettlementServer:GetCachedSOLData()
    local _solTimestamp = _data and _data:Timestamp()
    local _playerInfo = _data and _data:PlayerInfo()
    local _endGameInfo = _data and _data:EndGameInfo()
    local _escapeResult = _data and _data.EscapeResultType and _data:EscapeResultType()
    local _endGameType = _data and _data.EndGameType and _data:EndGameType()
    local _killPlayerCount
    if _endGameType == EGspPlayerGameStatusType.kGspPlayerGameStatusTypeEndGame and _endGameInfo then
      _killPlayerCount = 0
      for _, v in pairs(_endGameInfo.kill_array) do
        if v.enemy_type == EGspEnemyType.kGspEnemyTypePlayer or v.enemy_type == EGspEnemyType.kGspEnemyTypePlayerAI then
          _killPlayerCount = _killPlayerCount + 1
        end
      end
    end
    if _solTimestamp == nil or _playerInfo == nil or _endGameInfo == nil or _escapeResult == nil or _killPlayerCount == nil then
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(1, 5)
    else
      local totalPrice = _endGameInfo.match_stat.total_price
      local bIsEscaped = _escapeResult == EGspPlayerResultType.kGspPlayerResultEscaped
      local killingCount = _killPlayerCount
      local timePassed = os.time() - _solTimestamp
      if timePassed < 300 and not bIsEscaped then
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(1, 2)
      elseif timePassed < 300 and bIsEscaped and 500000 < totalPrice then
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(1, 3)
      elseif timePassed < 300 and 5 < killingCount then
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(1, 4)
      else
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(1, 5)
      end
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1763-1794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:TextBlockSet]
SandBoxMapView.TextBlockSet = function(self, text)
  if text == Loc.Connecting_None then
    self._wtVoiceTopText:SetText(text)
    self._wtVoiceEggText:SetText(Loc.Calling_NoRes)
    self._wtVoiceEggPanel:StopWidgetAnim(self._wtVoiceEggPanel.dong_loop)
    self._wtVoiceEggPanel:PlayWidgetAnim(self._wtVoiceEggPanel.jing_loop, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif text == Loc.Connecting_Calling or text == Loc.Connecting_PatchTh then
    self._wtVoiceTopText:SetText(text)
    self._wtVoiceEggText:SetText("")
    self._wtVoiceEggPanel:StopWidgetAnim(self._wtVoiceEggPanel.jing_loop)
    self._wtVoiceEggPanel:PlayWidgetAnim(self._wtVoiceEggPanel.dong_loop, 1, EUMGSequencePlayMode.Forward, 1, false)
  elseif text ~= "" then
    self._wtVoiceTopText:SetText(Loc.Connecting_Speaking)
    self._wtVoiceEggText:SetText(text)
    self._wtVoiceEggPanel:StopWidgetAnim(self._wtVoiceEggPanel.jing_loop)
    self._wtVoiceEggPanel:PlayWidgetAnim(self._wtVoiceEggPanel.dong_loop, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self._wtVoiceTopText:SetText(Loc.Connecting_None)
    self._wtVoiceEggText:SetText(text)
    self._wtVoiceEggPanel:StopWidgetAnim(self._wtVoiceEggPanel.dong_loop)
    self._wtVoiceEggPanel:PlayWidgetAnim(self._wtVoiceEggPanel.jing_loop, 1, EUMGSequencePlayMode.Forward, 1, false)
    if self._response == true then
      self._response = false
      Facade.SoundManager:PlayUIAudioEvent("UI_Radio_End")
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1796-1800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:RegisterTabInfo]
SandBoxMapView.RegisterTabInfo = function(self)
  self:UpdateTabDefaultInfo()
  self:RefreshTabView(self._tabInfo)
  self:ShowTopBarTab(true)
end

-- Original source @SandBoxMapView.lua, lines 1802-1811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:UpdateTabInfo]
SandBoxMapView.UpdateTabInfo = function(self, bShowTab)
  if not IsHD() then
    if not bShowTab then
      Module.CommonBar:SetTopTabGroup({}, 2)
    else
      self:UpdateTabDefaultInfo()
      Module.CommonBar:SetTopTabGroup(self._tabInfo, 2)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1813-1833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:SetTabInfo]
SandBoxMapView.SetTabInfo = function(self, modeGroup, tabTxt, tabSubTxt, imgPath, modeType, reddotTrieRegItem)
  if not modeGroup or modeGroup == 0 then
    modeGroup = 2
  end
  if not self._tabInfo then
    self._tabInfo = {}
  end
  self._tabInfo[modeGroup] = self._tabInfo[modeGroup] or {}
  self._tabInfo[modeGroup].tabTxtList = self._tabInfo[modeGroup].tabTxtList or {}
  self._tabInfo[modeGroup].tabSubTxtList = self._tabInfo[modeGroup].tabSubTxtList or {}
  self._tabInfo[modeGroup].imgPathList = self._tabInfo[modeGroup].imgPathList or {}
  self._tabInfo[modeGroup].modeTypeList = self._tabInfo[modeGroup].modeTypeList or {}
  self._tabInfo[modeGroup].reddotTrieRegItemList = self._tabInfo[modeGroup].reddotTrieRegItemList or {}
  table.insert(self._tabInfo[modeGroup].tabTxtList, tabTxt)
  table.insert(self._tabInfo[modeGroup].tabSubTxtList, tabSubTxt)
  table.insert(self._tabInfo[modeGroup].imgPathList, imgPath)
  table.insert(self._tabInfo[modeGroup].modeTypeList, modeType)
  if reddotTrieRegItem then
    self._tabInfo[modeGroup].reddotTrieRegItemList[#self._tabInfo[modeGroup].tabTxtList] = reddotTrieRegItem
  end
end

-- Original source @SandBoxMapView.lua, lines 1835-1900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:GenerateTabInfo]
SandBoxMapView.GenerateTabInfo = function(self)
  self._tabInfo = {}
  local EModeType = Module.SandBoxMap.Config.EModeType
  local bClose, modeGroup = Server.GameModeServer:CheckSOLIsAllClose()
  if not bClose then
    self:SetTabInfo(modeGroup, Module.SandBoxMap.Config.Loc.SOLModeText, Module.SandBoxMap.Config.Loc.SOLModeSubText, Module.SandBoxMap.Config.ModeIcon[EModeType.SOL], EModeType.SOL)
  else
    logerror("[SandBoxMap] SOL is all close")
  end
  bClose, modeGroup = Server.GameModeServer:CheckRaidIsAllClose()
  if not bClose then
    self:SetTabInfo(modeGroup, Module.SandBoxMap.Config.Loc.RaidModeText, Module.SandBoxMap.Config.Loc.RaidModeSubText, Module.SandBoxMap.Config.ModeIcon[EModeType.Raid], EModeType.Raid)
  else
    logerror("[SandBoxMap] raid is all close")
  end
  local bOpen = true
  bOpen, modeGroup = Server.GameModeServer:CheckHasNightMode()
  if bOpen then
    self:SetTabInfo(modeGroup, Module.SandBoxMap.Config.Loc.NightModeText, Module.SandBoxMap.Config.Loc.NightModeSubText, Module.SandBoxMap.Config.ModeIcon[EModeType.Night], EModeType.Night)
  else
    logerror("[SandBoxMap] Night is all close")
  end
  bOpen, modeGroup = Server.GameModeServer:CheckHasFloodMode()
  if bOpen then
    self:SetTabInfo(modeGroup, Module.SandBoxMap.Config.Loc.FloodModeText, Module.SandBoxMap.Config.Loc.FloodModeSubText, Module.SandBoxMap.Config.ModeIcon[EModeType.Flood], EModeType.Flood)
  else
    logerror("[SandBoxMap] flood is all close")
  end
  bOpen, modeGroup = Server.GameModeServer:CheckHasPoisonMode()
  if bOpen then
    self:SetTabInfo(modeGroup, Module.SandBoxMap.Config.Loc.PoisonModeText, Module.SandBoxMap.Config.Loc.PoisonModeSubText, Module.SandBoxMap.Config.ModeIcon[EModeType.Poison], EModeType.Poison)
  else
    logerror("[SandBoxMap] poison is all close")
  end
  bOpen, modeGroup = Server.GameModeServer:CheckHasBossMode()
  if bOpen then
    local reddotItem = {
      reddotDataConfigWithStyleList = {
        {
          obType = EReddotTrieObserverType.RebornGrowthLine,
          key = ""
        }
      }
    }
    self:SetTabInfo(modeGroup, Module.SandBoxMap.Config.Loc.BossModeText, Module.SandBoxMap.Config.Loc.BossModeSubText, Module.SandBoxMap.Config.ModeIcon[EModeType.Boss], EModeType.Boss, reddotItem)
  else
    logerror("[SandBoxMap] boss is all close")
  end
  bOpen, modeGroup = Server.GameModeServer:CheckHasPeakRankMode()
  if bOpen then
    self:SetTabInfo(modeGroup, Module.SandBoxMap.Config.Loc.SOLPeakRankModeText, Module.SandBoxMap.Config.Loc.SOLPeakRankModeSubText, Module.SandBoxMap.Config.ModeIcon[EModeType.PeakRank], EModeType.PeakRank)
  else
    logerror("[SandBoxMap] PeakRank is all close")
  end
  bOpen, modeGroup = Server.GameModeServer:CheckArenaIsNotLockByTime()
  if bOpen then
    self:SetTabInfo(modeGroup, Module.SandBoxMap.Config.Loc.ArenaModeText, Module.SandBoxMap.Config.Loc.ArenaModeSubText, Module.SandBoxMap.Config.ModeIcon[EModeType.Arena], EModeType.Arena)
  else
    logerror("[SandBoxMap] Arena is all close")
  end
  bOpen, modeGroup = Server.LobbySOLChallengeServer:IsChallengeModeOpen()
  if bOpen then
    self:SetTabInfo(modeGroup, Module.SandBoxMap.Config.Loc.SOLChallengeModeText, Module.SandBoxMap.Config.Loc.SOLChallengeModeSubText, Module.SandBoxMap.Config.ModeIcon[EModeType.SOLChallenge], EModeType.SOLChallenge)
  else
    logerror("[SandBoxMap] Challenge is all close")
  end
  self._tabTypeList = {}
  for key, value in pairs(self._tabInfo) do
    for i = 1, #value.modeTypeList do
      table.insert(self._tabTypeList, value.modeTypeList[i])
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 1902-1913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:UpdateTabDefaultInfo]
SandBoxMapView.UpdateTabDefaultInfo = function(self)
  local defalutIdx = 1
  if self._curModeType then
    for key, value in pairs(self._tabTypeList) do
      if self._curModeType == value then
        defalutIdx = key
      end
    end
  end
  loginfo("[SandBoxMap] defalutIdx:", defalutIdx)
  self._tabInfo.defalutIdx = defalutIdx
end

-- Original source @SandBoxMapView.lua, lines 1915-1924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:OnTabChanged]
SandBoxMapView.OnTabChanged = function(self, curIdx, lastIdx, tabLevel)
  loginfo("[SandBoxMap] OnTabChanged:", curIdx, lastIdx, tabLevel)
  if IsHD() then
    self:OnSwitchTarget(-1)
  end
  local tabMode = self._tabTypeList[curIdx]
  self:SwitchToMode(tabMode)
  self._tabIndex = curIdx
  Module.Guide:SendMsg(EGuideMsgSig.SandBoxMapViewTabChanged, lastIdx, curIdx, tabMode)
end

-- Original source @SandBoxMapView.lua, lines 1926-2044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:SwitchToMode]
SandBoxMapView.SwitchToMode = function(self, tabMode)
  loginfo("[SandBoxMapView] SwitchToMode", tabMode)
  self._wtTargetMainPanel:SetCanPlayHighlight(not self._bNeedJumpMap)
  self._wtNightMask:Collapsed()
  self:ShowBossTask(false)
  if tabMode == Module.SandBoxMap.Config.EModeType.SOLChallenge then
    local list = {}
    local ticketItemId = Server.LobbySOLChallengeServer:GetTicketItemId()
    table.insert(list, Module.CommonBar:GetCurrencyID(ticketItemId))
    if DFHD_LUA == 1 then
      table.insert(list, ECurrencyClientId.Diamond)
      table.insert(list, ECurrencyClientId.Tina)
    end
    Module.CommonBar:RefreshCurrencyTypeList(list, self)
  else
    local list = {}
    if DFHD_LUA == 1 then
      table.insert(list, ECurrencyClientId.Diamond)
      table.insert(list, ECurrencyClientId.Tina)
    end
    Module.CommonBar:RefreshCurrencyTypeList(list, self)
  end
  if tabMode == Module.SandBoxMap.Config.EModeType.PeakRank or tabMode == Module.SandBoxMap.Config.EModeType.Arena or tabMode == Module.SandBoxMap.Config.EModeType.SOLChallenge then
    self._wtTargetMainPanel:Hide(true)
    if tabMode == Module.SandBoxMap.Config.EModeType.PeakRank then
      self:ShowArenaPanel(false, true)
    else
      self:ShowPeakRankPanel(false, true)
    end
  else
    self:ShowPeakRankPanel(false, true)
    self:ShowArenaPanel(false, true)
    self._wtTargetMainPanel:Show(true)
  end
  if tabMode == Module.SandBoxMap.Config.EModeType.SOL then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapSOLMode)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchOperation)
    self:SetModeType(Module.SandBoxMap.Config.EModeType.SOL)
    self._wtBgBtn:Visible()
    self._wtVoiceEggPanel:Visible()
    self._wtTargetMainPanel:SwitchSOLToNormal()
    self._wtTargetMainPanel:SelectSOL(self._bNeedPlayAnim)
    self._bNeedPlayAnim = false
  elseif tabMode == Module.SandBoxMap.Config.EModeType.Raid then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapRaidMode)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchRaid)
    self:SetModeType(Module.SandBoxMap.Config.EModeType.Raid)
    self._wtBgBtn:Visible()
    self._wtVoiceEggPanel:Visible()
    self._wtTargetMainPanel:SelectRaid(self._bNeedPlayAnim)
    self._bNeedPlayAnim = false
  elseif tabMode == Module.SandBoxMap.Config.EModeType.Night then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapNightMode)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchNight)
    self:SetModeType(Module.SandBoxMap.Config.EModeType.Night)
    self._wtBgBtn:Visible()
    self._wtVoiceEggPanel:Visible()
    self._wtTargetMainPanel:SwitchSOLToNight()
    self._wtTargetMainPanel:SelectNight(self._bNeedPlayAnim)
    self._bNeedPlayAnim = false
    self._wtNightMask:SelfHitTestInvisible()
  elseif tabMode == Module.SandBoxMap.Config.EModeType.Flood then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapFloodMode)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchFlood)
    self:SetModeType(Module.SandBoxMap.Config.EModeType.Flood)
    self._wtBgBtn:Visible()
    self._wtVoiceEggPanel:Visible()
    self._wtTargetMainPanel:SwitchSOLToFlood()
    self._wtTargetMainPanel:SelectFlood(self._bNeedPlayAnim)
    self._bNeedPlayAnim = false
  elseif tabMode == Module.SandBoxMap.Config.EModeType.Poison then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapPoisonMode)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchOperation)
    self:SetModeType(Module.SandBoxMap.Config.EModeType.Poison)
    self._wtBgBtn:Visible()
    self._wtVoiceEggPanel:Visible()
    self._wtTargetMainPanel:SwitchSOLToPoison()
    self._wtTargetMainPanel:SelectPoison(self._bNeedPlayAnim)
    self._bNeedPlayAnim = false
  elseif tabMode == Module.SandBoxMap.Config.EModeType.Boss then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapBossMode)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchBoss)
    self:SetModeType(Module.SandBoxMap.Config.EModeType.Boss)
    self._wtBgBtn:Visible()
    self._wtVoiceEggPanel:Collapsed()
    self:ShowBossTask(true)
    self._wtTargetMainPanel:SwitchSOLToBoss()
    self._wtTargetMainPanel:SelectBoss(self._bNeedPlayAnim)
    self._bNeedPlayAnim = false
    self:RefreshBossTask()
  elseif tabMode == Module.SandBoxMap.Config.EModeType.Arena then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapArenaMode)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchArena)
    self:SetModeType(Module.SandBoxMap.Config.EModeType.Arena)
    self._wtBgBtn:Collapsed()
    self._wtVoiceEggPanel:Collapsed()
    self._wtTargetMainPanel:SelectArena()
    self:ShowArenaPanel(true)
    self._bNeedPlayAnim = true
  elseif tabMode == Module.SandBoxMap.Config.EModeType.SOLChallenge then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapSOLChallengeMode)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchSOLChallenge)
    self:SetModeType(Module.SandBoxMap.Config.EModeType.SOLChallenge)
    self._wtBgBtn:Collapsed()
    self._wtVoiceEggPanel:Collapsed()
    self._wtTargetMainPanel:SelectSOLChallenge()
    self:ShowArenaPanel(true)
    self._bNeedPlayAnim = true
  elseif tabMode == Module.SandBoxMap.Config.EModeType.PeakRank then
    LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SandBoxMapPeakRankMode)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchPeakRank)
    self:SetModeType(Module.SandBoxMap.Config.EModeType.PeakRank)
    self._wtBgBtn:Collapsed()
    self._wtVoiceEggPanel:Collapsed()
    self._wtTargetMainPanel:SelectPeakRank()
    self:ShowPeakRankPanel(true)
    self._bNeedPlayAnim = true
  end
end

-- Original source @SandBoxMapView.lua, lines 2046-2074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ShowBossTask]
SandBoxMapView.ShowBossTask = function(self, bShow)
  if bShow then
    self._wtBossTabEndImage:SelfHitTestInvisible()
  else
    self._wtBossTabEndImage:Collapsed()
  end
  if VersionUtil:IsBuildInExper() or not Server.RebornGrowthLineServer:IsRebornGrowthLineOpen() then
    self._wtBossTaskPanel:Collapsed()
    return
  end
  if bShow then
    self._wtBossTaskPanel:SelfHitTestInvisible()
  else
    self._wtBossTaskPanel:Collapsed()
  end
  if not IsHD() then
    return
  end
  if bShow then
    if not self._bossTaskHandler then
      self._bossTaskHandler = self:AddInputActionBinding("JumpMandel", EInputEvent.IE_Pressed, self._OnClickBossTask, self, EDisplayInputActionPriority.UI_Stack)
    end
  elseif self._bossTaskHandler then
    self:RemoveInputActionBinding(self._bossTaskHandler)
    self._bossTaskHandler = nil
  end
end

-- Original source @SandBoxMapView.lua, lines 2076-2111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:RefreshBossTask]
SandBoxMapView.RefreshBossTask = function(self)
  if VersionUtil:IsBuildInExper() or not Server.RebornGrowthLineServer:IsRebornGrowthLineOpen() then
    return
  end
  local bossLevelInfo = Module.RebornGrowthLine:GetCurLevelInfo()
  self._wtBossTitleText:SetText(bossLevelInfo.majorName)
  self._wtBossLevelText:SetText(bossLevelInfo.minorName)
  self._wtBossLevelImage:Collapsed()
  local rebirthline = Server.RebornGrowthLineServer:FetchRebornQuestLine()
  if rebirthline then
    local textLoc = Module.SandBoxMap.Config.Loc
    local taskInfo = Server.RebornGrowthLineServer:GetQuestWeeklyProgress()
    local bIsUnlock = Server.RebornGrowthLineServer:IsPrerequestFinished()
    if bIsUnlock then
      self._wtBossClickImage:Collapsed()
      local bSoliderFinished = taskInfo.soldierProgress == taskInfo.soldierTotalProgress
      local bBossFinished = taskInfo.bossProgress == taskInfo.bossTotalProgress
      if bSoliderFinished and bBossFinished then
        self._wtBossTaskText:SetText(textLoc.BossWeeklyTaskFinishText)
        self._wtBossTaskText1:SetText("")
      else
        self._wtBossTaskText1:SetText(StringUtil.SequentialFormat(textLoc.TextFormatText, rebirthline.textBossWeekly, StringUtil.SequentialFormat(textLoc.TaskFormatText, taskInfo.bossProgress, taskInfo.bossTotalProgress)))
        self._wtBossTaskText:SetText(StringUtil.SequentialFormat(textLoc.TextFormatText, rebirthline.textMinionWeekly, StringUtil.SequentialFormat(textLoc.TaskFormatText, taskInfo.soldierProgress, taskInfo.soldierTotalProgress)))
      end
    else
      self._wtBossClickImage:SelfHitTestInvisible()
      local unlockTaskName = Module.RebornGrowthLine:GetQuestPrerequestName()
      self._wtBossTaskText1:SetText(StringUtil.SequentialFormat(textLoc.TextFormatText, rebirthline.textBossWeekly, StringUtil.SequentialFormat(textLoc.BossTaskNotFinishText, unlockTaskName)))
      self._wtBossTaskText:SetText(StringUtil.SequentialFormat(textLoc.TextFormatText, rebirthline.textMinionWeekly, StringUtil.SequentialFormat(textLoc.TaskFormatText, taskInfo.soldierProgress, taskInfo.soldierTotalProgress)))
    end
  end
  if self:IsAnimationPlaying(self.WBP_StrategicSelectionMain_RedOwlHunting_in) then
    self:StopAnimation(self.WBP_StrategicSelectionMain_RedOwlHunting_in)
  end
  self:PlayAnimation(self.WBP_StrategicSelectionMain_RedOwlHunting_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SandBoxMapView.lua, lines 2113-2115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:GetCurModeType]
SandBoxMapView.GetCurModeType = function(self)
  return self._curModeType
end

-- Original source @SandBoxMapView.lua, lines 2117-2125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:SetModeType]
SandBoxMapView.SetModeType = function(self, modeType)
  if modeType == self._curModeType then
    return
  end
  self._preModeType = self._curModeType
  self._curModeType = modeType
  Module.SandBoxMap.Field:SetModeType(modeType)
  loginfo("[SandBoxMap] SetModeType:", self._curModeType, self._preModeType)
end

-- Original source @SandBoxMapView.lua, lines 2127-2152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ShowTab]
SandBoxMapView.ShowTab = function(self, bShow)
  bShow = setdefault(bShow, true)
  loginfo("[SandBoxMap] ShowTab:", bShow)
  if bShow then
    self._wtTabCanvas:SelfHitTestInvisible()
    if IsHD() and self._wtNavGroup and not self._OnFocusNavGroupReceivedHandle then
      self._OnFocusNavGroupReceivedHandle = self._wtNavGroup.OnNavGroupFocusReceivedEvent:Add(CreateCPlusCallBack(self._OnNavGroupReceived, self))
    end
  else
    self._wtTabCanvas:Collapsed()
    if IsHD() and self._OnFocusNavGroupReceivedHandle and self._wtNavGroup then
      self._wtNavGroup.OnNavGroupFocusReceivedEvent:Remove(self._OnFocusNavGroupReceivedHandle)
      self._OnFocusNavGroupReceivedHandle = nil
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 2154-2162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_OnNavGroupReceived]
SandBoxMapView.OnNavGroupReceived = function(self, navGroup)
  if self._wtNavGroup and self._wtNavGroup == navGroup and navGroup ~= Module.SandBoxMap.Field:GetFocusNavGroup() then
    loginfo("[SandBoxMap] _OnNavGroupReceived")
    Module.SandBoxMap.Field:SetFocusNavGroup(navGroup)
    self:_EnableTabDPad(true)
  end
end

-- Original source @SandBoxMapView.lua, lines 2164-2171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_OnNavGroupFocusChanged]
SandBoxMapView.OnNavGroupFocusChanged = function(self, navGroup)
  if self._wtNavGroup and self._wtNavGroup ~= navGroup then
    loginfo("[SandBoxMap _OnNavGroupLeaved")
    self:_EnableTabDPad(false)
  end
end

-- Original source @SandBoxMapView.lua, lines 2173-2198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_EnableTabDPad]
SandBoxMapView.EnableTabDPad = function(self, bEnable)
  loginfo("[SandBoxMap] _OnNavGroup _EnableTabDPad", bEnable)
  if bEnable then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoDPadUpDown_NoA, self)
    if not self._tabUpHandler then
      self._tabUpHandler = self:AddInputActionBinding("Common_DpadUp_Gamepad", EInputEvent.IE_Pressed, self.SwitchToPrevTab, self, EDisplayInputActionPriority.UI_Stack)
    end
    if not self._tabDownHandler then
      self._tabDownHandler = self:AddInputActionBinding("Common_DpadDown_Gamepad", EInputEvent.IE_Pressed, self.SwitchToNextTab, self, EDisplayInputActionPriority.UI_Stack)
    end
    loginfo("[SandBoxMap] _OnNavGroup _EnableTabDPad focus", self._tabIndex)
    if self._wtTabs[self._tabIndex] then
      WidgetUtil.SetUserFocusToWidget(self._wtTabs[self._tabIndex], true)
    end
  else
    if self._tabUpHandler then
      self:RemoveInputActionBinding(self._tabUpHandler)
      self._tabUpHandler = nil
    end
    if self._tabDownHandler then
      self:RemoveInputActionBinding(self._tabDownHandler)
      self._tabDownHandler = nil
    end
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  end
end

-- Original source @SandBoxMapView.lua, lines 2200-2213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:_OnClickTab]
SandBoxMapView.OnClickTab = function(self, index)
  loginfo("[SandBoxMap] _OnClickTab:", index)
  if self._tabIndex == index then
    return
  end
  self:OnTabChanged(index, self._tabIndex, 2)
  for i = 1, #self._wtTabs do
    if i == index then
      self._wtTabs[i]:Select(true)
    else
      self._wtTabs[i]:Select(false)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 2215-2298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:RefreshTabView]
SandBoxMapView.RefreshTabView = function(self, regInfo)
  if table.isempty(regInfo) then
    logerror("[SandBoxMapView] RefreshTabView tabinfo is 0")
    return
  end
  if self._wtNavGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
  end
  if IsHD() then
    self._tabCount = #self._tabTypeList
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtTabCanvas, self, "Hittest")
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtImageTabPanel)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtNormalTabPanel)
  self._wtTabs = {}
  local tabIndex = 0
  for i = 1, 2 do
    local uiNameId = 0
    local parentPanel
    if i == 1 then
      uiNameId = UIName2ID.SandBoxMapImageTabView
      parentPanel = self._wtImageTabPanel
      if regInfo[1] then
        self._wtImageTabText:SelfHitTestInvisible()
      else
        self._wtImageTabText:Collapsed()
      end
    else
      uiNameId = UIName2ID.SandBoxMapTabView
      parentPanel = self._wtNormalTabPanel
      if regInfo[2] then
        self._wtNormalTabTextPanel:SelfHitTestInvisible()
      else
        self._wtNormalTabTextPanel:Collapsed()
      end
    end
    local subCount = regInfo[i] and #regInfo[i].tabTxtList or 0
    if 0 < subCount then
      for j = 1, subCount do
        local itemIns, instanceId = Facade.UIManager:AddSubUI(self, uiNameId, parentPanel)
        local item = getfromweak(itemIns)
        if item then
          tabIndex = tabIndex + 1
          table.insert(self._wtTabs, item)
          item:RemoveEvent("OnClicked")
          item:BindEvent("OnClicked", self._OnClickTab, self, tabIndex)
          item:SetModeType(self._tabTypeList[tabIndex])
          item:SetData(regInfo[i].tabTxtList[j], regInfo[i].tabSubTxtList[j], regInfo[i].imgPathList[j], regInfo[i].reddotTrieRegItemList[j])
          if item.SetIsLast then
            item:SetIsLast(tabIndex == self._tabCount)
          end
          if self._wtNavGroup then
            self._wtNavGroup:AddNavWidgetToArray(item)
          end
        end
      end
    end
  end
  if self._wtNavGroup then
    if not self._OnFocusNavGroupReceivedHandle then
      self._OnFocusNavGroupReceivedHandle = self._wtNavGroup.OnNavGroupFocusReceivedEvent:Add(CreateCPlusCallBack(self._OnNavGroupReceived, self))
    end
    self._wtNavGroup:MarkIsStackControlGroup()
  end
  self._wtTargetMainPanel:SetOwnerWidget(self)
  if self._curModeType ~= Module.SandBoxMap.Config.EModeType.Arena and self._curModeType ~= Module.SandBoxMap.Config.EModeType.SOLChallenge and self._curModeType ~= Module.SandBoxMap.Config.EModeType.PeakRank then
    self._wtTargetMainPanel:FocusPanel(true)
  elseif self._wtNavGroup then
    local focusIndex = self._tabIndex == -1 and regInfo.defalutIdx or self._tabIndex
    if self._wtTabs[focusIndex] then
      loginfo("[SandBoxMap] _OnNavGroup _EnableTabDPad RefreshTabView focus", focusIndex)
      WidgetUtil.SetUserFocusToWidget(self._wtTabs[focusIndex], true)
    else
      loginfo("[SandBoxMap] _OnNavGroup _EnableTabDPad RefreshTabView focus default", focusIndex)
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
    end
  end
  self:_OnClickTab(regInfo.defalutIdx)
end

-- Original source @SandBoxMapView.lua, lines 2301-2307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ClearNavigationGroups]
SandBoxMapView.ClearNavigationGroups = function(self)
  loginfo("[SandBoxMap] _OnNavGroup ClearNavigationGroups")
  WidgetUtil.RemoveNavigationGroup(self)
  Module.SandBoxMap.Field:SetFocusNavGroup(nil)
  self:_EnableTabDPad(false)
end

-- Original source @SandBoxMapView.lua, lines 2309-2321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:SwitchToPrevTab]
SandBoxMapView.SwitchToPrevTab = function(self)
  loginfo("[SandBoxMap] _OnNavGroupReceived SwitchToPrevTab")
  if self._wtTabs and self._tabIndex and self._tabCount and self._tabCount > 1 then
    local index = self._tabIndex - 1
    if index < 1 then
      index = self._tabCount
    end
    self:_OnClickTab(index)
    if WidgetUtil.IsGamepad() then
      WidgetUtil.SetUserFocusToWidget(self._wtTabs[index], true)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 2323-2335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:SwitchToNextTab]
SandBoxMapView.SwitchToNextTab = function(self)
  loginfo("[SandBoxMap] _OnNavGroupReceived SwitchToNextTab")
  if self._wtTabs and self._tabIndex and self._tabCount and self._tabCount > 1 then
    local index = self._tabIndex + 1
    if index > self._tabCount then
      index = 1
    end
    self:_OnClickTab(index)
    if WidgetUtil.IsGamepad() then
      WidgetUtil.SetUserFocusToWidget(self._wtTabs[index], true)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 2338-2349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ReportLog]
SandBoxMapView.ReportLog = function(self, mapId)
  if not self.bReportLog then
    self.bReportLog = true
    local Field = Module.SandBoxMap.Field
    local matchMode = Field:GetSelectedMatchMode()
    if not mapId and matchMode then
      mapId = matchMode.map_id
    end
    mapId = mapId or 0
    LogAnalysisTool.DoSendStrategicSelectionLog(mapId, 0, self.stayTime, Field:GetClickRewardCount(), Field:GetClickQuestionCount(), 1, Field:GetEntranceClickInfo())
  end
end

-- Original source @SandBoxMapView.lua, lines 2352-2384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ShowPeakRankPanel]
SandBoxMapView.ShowPeakRankPanel = function(self, bShow, bImmediately)
  bShow = setdefault(bShow, true)
  if bShow then
    if self._wtPeakRankPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapPeakRankView, self._wtPeakRankPanelInsId) then
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapPeakRankView, self._wtPeakRankPanelInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:SetNavOwnerWidget(self)
        uiIns:Show()
        uiIns:RefreshView()
        uiIns:EnableNavgation(true)
      end
    else
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SandBoxMapPeakRankView, self._wtPeakRankSlot)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        self._wtPeakRankPanelInsId = instanceId
        uiIns:SetNavOwnerWidget(self)
        uiIns:Show()
        uiIns:RefreshView()
        uiIns:EnableNavgation(true)
      end
    end
  elseif self._wtPeakRankPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapPeakRankView, self._wtPeakRankPanelInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapPeakRankView, self._wtPeakRankPanelInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:Hide(true, bImmediately)
    end
  end
end

-- Original source @SandBoxMapView.lua, lines 2388-2418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SandBox.SandBoxMapView][string:ShowArenaPanel]
SandBoxMapView.ShowArenaPanel = function(self, bShow, bImmediately)
  bShow = setdefault(bShow, true)
  if bShow then
    if self._wtArenaPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapArenaMainView, self._wtArenaPanelInsId) then
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapArenaMainView, self._wtArenaPanelInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:SetNavOwnerWidget(self)
        uiIns:Show()
        uiIns:RefreshView()
      end
    else
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.SandBoxMapArenaMainView, self._wtArenaSlot)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        self._wtArenaPanelInsId = instanceId
        uiIns:SetNavOwnerWidget(self)
        uiIns:Show()
        uiIns:RefreshView()
      end
    end
  elseif self._wtArenaPanelInsId and Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapArenaMainView, self._wtArenaPanelInsId) then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.SandBoxMapArenaMainView, self._wtArenaPanelInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:Hide(true, bImmediately)
    end
  end
end

return SandBoxMapView
