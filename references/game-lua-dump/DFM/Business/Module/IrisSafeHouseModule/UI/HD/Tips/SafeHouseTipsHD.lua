-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD
-- Debug sources: @SafeHouseTipsHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeHouseTipsHD = {}

-- Original source @SafeHouseTipsHD.lua, lines 28-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:Ctor]
SafeHouseTipsHD.Ctor = function(self)
  loginfo("SafeHouseTipsHD:Ctor")
  self._wtTextState = self:Wnd("_wtTextState", UITextBlock)
  self._wtTextMap = self:Wnd("_wtTextMap", UITextBlock)
  self._wtTextNum = self:Wnd("_wtTextNum", UITextBlock)
  self._wtTextMatchNum = self:Wnd("DFTextBlock_64", UITextBlock)
  self._wtInputSummary = self:Wnd("_wtInputSummary", InputSummaryItemHD)
  self._hCancel = nil
  self._prepareJoinMatch = false
  self._styleState = ETipsStyleState.Hidden
  self._gameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
end

-- Original source @SafeHouseTipsHD.lua, lines 42-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_ChangeStyleState]
SafeHouseTipsHD.ChangeStyleState = function(self, newState)
  if newState ~= self._styleState then
    if newState > ETipsStyleState.Hidden then
      self:BP_SetStyle(newState - 1)
    end
    self._styleState = newState
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 52-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:OnClose]
SafeHouseTipsHD.OnClose = function(self)
  loginfo("SafeHouseTipsHD:OnClose")
  self:_RemoveShortcut()
end

-- Original source @SafeHouseTipsHD.lua, lines 57-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:OnOpen]
SafeHouseTipsHD.OnOpen = function(self)
  loginfo("SafeHouseTipsHD:OnOpen")
  self:AddLuaEvent(Module.Team.Config.evtSeatInfoChanged, self._RefreshState, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self._RefreshState, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateStateChanged, self._RefreshState, self)
  self:AddLuaEvent(Module.Team.Config.evtIsInTeamChanged, self._RefreshState, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateJoined, self._RefreshState, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOnSetOutfitFlag, self._RefreshState, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtStartMatching, self._OnStartMatching, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtEndMatching, self._OnEndMatching, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtPrepareJoinMatch, self._OnPrepareJoinMatch, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtShowSquadPickWidget, self._OnShowSquadPickWidget, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtShowMatchReadyWidget, self._OnShowMatchReadyWidget, self)
  self:AddLuaEvent(Server.GameModeServer.Events.evtMatchModeUpdated, self._RefreshState, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self._RefreshState, self)
  self._hasShowedTimeoutTip = false
  Timer.DelayCall(0.01, self._RefreshState, self)
end

-- Original source @SafeHouseTipsHD.lua, lines 82-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:OnShow]
SafeHouseTipsHD.OnShow = function(self)
  loginfo("SafeHouseTipsHD:OnShow")
  self._hasShowedTimeoutTip = false
  self:_RefreshState()
end

-- Original source @SafeHouseTipsHD.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:RefreshState]
SafeHouseTipsHD.RefreshState = function(self)
  self:_RefreshState()
end

-- Original source @SafeHouseTipsHD.lua, lines 92-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_OnPrepareJoinMatch]
SafeHouseTipsHD.OnPrepareJoinMatch = function(self)
  loginfo("SafeHouseTipsHD:_OnPrepareJoinMatch")
end

-- Original source @SafeHouseTipsHD.lua, lines 98-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_OnShowMatchReadyWidget]
SafeHouseTipsHD.OnShowMatchReadyWidget = function(self, fShowMatchReadyCallback, solRoomTeamRes)
  loginfo("SafeHouseTipsHD:_OnShowMatchReadyWidget")
  self._fShowMatchReadyCallback = fShowMatchReadyCallback
  self._solRoomTeamRes = solRoomTeamRes
  self._prepareJoinMatch = true
  self:_RefreshState()
end

-- Original source @SafeHouseTipsHD.lua, lines 107-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_OnShowSquadPickWidget]
SafeHouseTipsHD.OnShowSquadPickWidget = function(self)
  loginfo("SafeHouseTipsHD:_OnShowSquadPickWidget")
  self:_CloseSelf()
end

-- Original source @SafeHouseTipsHD.lua, lines 113-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_OnStartMatching]
SafeHouseTipsHD.OnStartMatching = function(self)
  loginfo("SafeHouseTipsHD:_OnStartMatching")
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchFound)
  self._startTime = TimeUtil:GetCurrentTime()
  self._isShowNumPanel = false
  self._isShowedPleaseWait = false
  self._bossMatchTipsShowedCount = 0
  self._isBossFirstTipsShowed = false
  self._isBossMode = Facade.GameFlowManager:CheckMainFlowSOL(self._gameFlow) and Server.GameModeServer:CheckMatchModeIsBossMode()
  self:Wnd("DFCanvasPanel_151", UIWidgetBase):Collapsed()
  self:_RefreshState()
end

-- Original source @SafeHouseTipsHD.lua, lines 127-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_OnEndMatching]
SafeHouseTipsHD.OnEndMatching = function(self)
  loginfo("SafeHouseTipsHD:_OnEndMatching")
  if Server.MatchServer:GetIsWaitForGotoGame() then
    Module.IrisSafeHouse.Field:SetMatchTipsHD(nil)
  else
    self:_RefreshState()
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 138-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_IsMapSelected]
SafeHouseTipsHD.IsMapSelected = function(self)
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
    local gameModeServer = Server.GameModeServer
    local matchMode = gameModeServer:GetMatchMode()
    loginfo("SafeHouseTipsHD:_IsMapSelected SOL", matchMode and matchMode.map_id or 0)
    return not gameModeServer:CheckUnknowMode(matchMode)
  elseif Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
    local selectedModeList = Module.BattlefieldEntry:GetSelectedModeList()
    loginfo("SafeHouseTipsHD:_IsMapSelected MP", selectedModeList and #selectedModeList or 0)
    return selectedModeList and 0 < #selectedModeList
  else
    logerror("SafeHouseTipsHD:_IsMapSelected, invalid armedForceMode!!!")
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 158-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_Cancel]
SafeHouseTipsHD.Cancel = function(self)
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
    LogAnalysisTool.SignButtonClicked(10120015)
  else
  end
  if Server.TeamServer:IsMember() then
    Server.TeamServer:SendMatchReady(false)
  else
    Server.TeamServer:SendCancelMatching()
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 172-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_QuitAction]
SafeHouseTipsHD.QuitAction = function(self)
  local gameModeServer = Server.GameModeServer
  local TeamSvr = Server.TeamServer
  if TeamSvr:IsMatching() then
    TeamSvr:SendCancelMatching()
  end
  if TeamSvr:IsCaptial() then
    local targetMatchMode = {
      Server.GameModeServer:GetUnknownGameMode()
    }
    TeamSvr:AsyncChangeTeamMatchMode(TeamSvr:GetTeamID(), targetMatchMode, TeamSvr:GetAutoMatchTeamMates())
    return
  elseif not TeamSvr:IsInTeam() then
    gameModeServer:ResetMatchMode()
  else
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.GamePlayNotOpen)
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 206-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_AddShortcut]
SafeHouseTipsHD.AddShortcut = function(self, _shotCutType)
  local func = {}
  local actionName = ""
  if _shotCutType == shotCutType.cancel then
    func = self._Cancel
    actionName = "CancelMatch"
  else
    func = self._QuitAction
    actionName = "QuitAction"
  end
  local eventProxy = SafeCallBack(func, self)
  self:_RemoveShortcut()
  self._hCancel = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, eventProxy, nil, EDisplayInputActionPriority.UI_Tip)
  self._wtInputSummary:SetData(actionName, eventProxy)
  if _shotCutType == shotCutType.cancel and WidgetUtil.GetCurrentInputType() == EGPInputType.Gamepad then
    self._wtInputSummary._wtKeyIconBox:BP_ShowHoldProgressBarTips(true)
    self:AddHoldInputActionProgressedBinding(self._hCancel, self._OnConfirmStartInLongPressing, self)
    self:AddHoldInputActionReleaseBinding(self._hCancel, self._OnConfirmStartLongPressFinished, self)
  end
  if IsHD() then
    self._wtInputSummary:EnableAutoSetVisibility(true)
  else
    self._wtInputSummary:SelfHitTestInvisible()
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 248-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_OnConfirmStartInLongPressing]
SafeHouseTipsHD.OnConfirmStartInLongPressing = function(self, percent)
  if not IsHD() then
    return
  end
  if self._wtInputSummary._wtKeyIconBox then
    self._wtInputSummary._wtKeyIconBox:BP_UpdateProgressBar(percent)
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 258-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_OnConfirmStartLongPressFinished]
SafeHouseTipsHD.OnConfirmStartLongPressFinished = function(self)
  if not IsHD() then
    return
  end
  if self._wtInputSummary._wtKeyIconBox then
    self._wtInputSummary._wtKeyIconBox:BP_UpdateProgressBar(0)
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 268-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_RemoveShortcut]
SafeHouseTipsHD.RemoveShortcut = function(self)
  if self._hCancel then
    self:RemoveInputActionBinding(self._hCancel)
    self._hCancel = nil
  end
  self._wtInputSummary:Collapsed()
end

-- Original source @SafeHouseTipsHD.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_ShowMatchSuccess]
SafeHouseTipsHD.ShowMatchSuccess = function(self)
  self._wtTextState:SetText(Config.Loc.MatchTipsSuccessHD)
end

-- Original source @SafeHouseTipsHD.lua, lines 280-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_UpdateMatchTime]
SafeHouseTipsHD.UpdateMatchTime = function(self)
  if not Server.MatchServer:GetIsMatching(true) then
    logwarning("not in matching!")
    return
  end
  local time = TimeUtil:GetCurrentTime() - self._startTime
  local timeMMSS = TimeUtil.GetSecondsFormatMMSSStr(time)
  self._wtTextState:SetText(timeMMSS)
  if 10 <= time then
    if not self._isShowNumPanel then
      local predictTime = 0
      if Facade.GameFlowManager:CheckMainFlowSOL(self._gameFlow) then
        predictTime = Module.Match:GetNextPredictTimeByCurTime(0) or 0
      else
        predictTime = Module.Match:GetMatchPredictTime()
      end
      if predictTime ~= 0 then
        self._isShowNumPanel = true
        self:PlayAnimation(self.Anima_chaoshi, 0, 1, 0, 1, false)
      end
    end
    if self._isShowNumPanel then
      local predictTime = 0
      local matchNumStr = "?"
      if self._gameFlow == EGameFlowStageType.Lobby then
        predictTime = Module.Match:GetMatchPredictTime()
        local currentNum = Module.Match:GetCurrentPeopleNum(time)
        local needNum = Module.Match:GetNeedPeopleNum()
        local numStr = StringUtil.Key2StrFormat(Module.CommonTips.Config.Loc.CurNumTotalNum, {curNum = currentNum, totalNum = needNum})
        local predictTimeStr = string.format(Module.CommonTips.Config.Loc.PredictTime, predictTime)
        if predictTime ~= 0 then
          matchNumStr = numStr .. "  " .. predictTimeStr
        else
          matchNumStr = numStr
        end
      else
        predictTime = Module.Match:GetNextPredictTimeByCurTime(time)
        if predictTime == 0 then
          matchNumStr = ""
        else
          local maxPredictTime = Module.Match:GetMaxPredictTime()
          if predictTime and maxPredictTime and predictTime == maxPredictTime then
            matchNumStr = string.format(Module.CommonTips.Config.Loc.PredictTimeExceed, predictTime)
          else
            matchNumStr = string.format(Module.CommonTips.Config.Loc.PredictTime, predictTime or 0)
          end
        end
      end
      self._wtTextMatchNum:SetText(matchNumStr)
    end
  end
  if IsConsole() and not Server.AccountServer:IsCrossPlat() then
    logerror("SafeHouseTipsHD:Tick", time, self._hasShowedTimeoutTip, Server.TeamServer:IsMatching(), Server.GameModeServer:IsPlayerNumSingle(), Server.TeamServer:IsCaptial())
    if 60 < time and not self._hasShowedTimeoutTip then
      local params = {
        title = Module.CommonTips.Config.Loc.MatchTimeOutTitle,
        content = Module.CommonTips.Config.Loc.MatchTimeOutContent,
        hideCloseBtn = true,
        backgroudUnableClick = true,
        hideEscBtn = true
      }
      if Server.TeamServer:IsCaptial() then
        self._hasShowedTimeoutTip = true
        params.btnStyle = 1
        params.btnText = {
          Module.CommonTips.Config.Loc.BtnCancel
        }
        params.btnClick = {
          function()
          end
        }
        Facade.UIManager:AsyncShowUI(UIName2ID.CommonSetUpPopWindows, nil, nil, params)
      elseif Server.TeamServer:IsMatching() or Server.GameModeServer:IsPlayerNumSingle() then
        self._hasShowedTimeoutTip = true
        if IsXboxSeries() then
          params.btnStyle = 1
          params.btnText = {
            Module.CommonTips.Config.Loc.BtnCancel
          }
          params.btnClick = {
            function()
            end
          }
        else
          params.btnStyle = 2
          params.btnText = {
            Module.CommonTips.Config.Loc.BtnCancel,
            Module.CommonTips.Config.Loc.MatchTimeOutConfirm
          }
          params.btnClick = {
            function()
            end,
            function()
              Server.TeamServer:SendCancelMatching()
              local SystemSettingConfig = require("DFM.Business.Module.SystemSettingModule.SystemSettingConfig")
              Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDMainView, function()
                Module.SystemSetting.Config.Event.evtSetUserFocusToCrossplay:Invoke()
              end, nil, SystemSettingConfig.ESystemSettingHDPanel.GamePlaySetting)
            end
          }
        end
        Facade.UIManager:AsyncShowUI(UIName2ID.CommonSetUpPopWindows, nil, nil, params)
      end
    end
  end
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
    if self._isBossMode and IsBuildRegionCN() then
      if time > BossTipsFirstTime then
        if (time - BossTipsFirstTime) % BossTipsNextTime == 0 then
          local count = (time - BossTipsFirstTime) / BossTipsNextTime
          if self._bossMatchTipsShowedCount ~= count then
            self._bossMatchTipsShowedCount = count
            Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.BossTeamMatchLongTime, 3)
          end
        end
      elseif time == BossTipsFirstTime and not self._isBossFirstTipsShowed then
        self._isBossFirstTipsShowed = true
        Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.BossTeamMatchLongTime, 3)
      end
    end
  else
    if time == 30 then
      Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.MatchExtend, 3)
    end
    if 70 <= time then
      local remainder = (time - 30) % 45
      if remainder == 0 then
        Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.MatchExtend, 3)
      end
    end
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 426-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_StopMatchTime]
SafeHouseTipsHD.StopMatchTime = function(self)
  loginfo("SafeHouseTipsHD:_StopMatchTime")
  if self._timer then
    self._timer:Stop()
    self._timer = nil
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 435-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_ShowMatchTime]
SafeHouseTipsHD.ShowMatchTime = function(self)
  loginfo("SafeHouseTipsHD:_ShowMatchTime")
  self:_StopMatchTime()
  self._timer = Timer:NewIns(0.5, 0)
  self._timer:AddListener(self._UpdateMatchTime, self)
  if not self._startTime then
    self._startTime = TimeUtil:GetCurrentTime()
  end
  self._timer:Start()
  self:_UpdateMatchTime()
  self._wtTextState:SelfHitTestInvisible()
end

-- Original source @SafeHouseTipsHD.lua, lines 449-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_ShowMapName]
SafeHouseTipsHD.ShowMapName = function(self)
  self._wtTextMap:SetText(Module.Match:GetMapName())
end

-- Original source @SafeHouseTipsHD.lua, lines 457-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_ShowWaiting]
SafeHouseTipsHD.ShowWaiting = function(self)
  self._wtTextState:SetText(Config.Loc.MatchTipsWaitingHD)
  self._wtTextState:SelfHitTestInvisible()
end

-- Original source @SafeHouseTipsHD.lua, lines 462-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_HideWaiting]
SafeHouseTipsHD.HideWaiting = function(self)
  self._wtTextState:Collapsed()
end

-- Original source @SafeHouseTipsHD.lua, lines 466-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_ShowReadyNum]
SafeHouseTipsHD.ShowReadyNum = function(self, readyNum, totalNum)
  local readyText = string.format(Config.Loc.MatchTipsReadyNumHD, readyNum, totalNum)
  local readyText = string.format("（%d/%d）", readyNum, totalNum)
  self._wtTextNum:SetText(readyText)
  self._wtTextNum:SelfHitTestInvisible()
end

-- Original source @SafeHouseTipsHD.lua, lines 474-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_HideReadyNum]
SafeHouseTipsHD.HideReadyNum = function(self)
  self._wtTextNum:Collapsed()
end

-- Original source @SafeHouseTipsHD.lua, lines 478-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_GetReadyAndTotalNum]
SafeHouseTipsHD.GetReadyAndTotalNum = function(self)
  loginfo("SafeHouseTipsHD:_GetReadyAndTotalNum")
  local members = Server.TeamServer:GetMembers()
  local readyNum = 0
  local totalNum = Server.TeamServer:GetTeamNum()
  for _, v in pairs(members) do
    loginfo("id", v.PlayerID, "state", v.State, "isCaptain", Server.TeamServer:IsCaptial(v.PlayerID))
    if Server.TeamServer:IsCaptial(v.PlayerID) or v.State & TeamMemberState.MemReady ~= 0 and v.State & TeamMemberState.MemInMatch == 0 then
      readyNum = readyNum + 1
    end
  end
  return readyNum, totalNum
end

-- Original source @SafeHouseTipsHD.lua, lines 493-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_ShowTeamReady]
SafeHouseTipsHD.ShowTeamReady = function(self)
  local readyNum, totalNum = self:_GetReadyAndTotalNum()
  self._wtTextState:SetText(string.format(Config.Loc.MatchTipsTeamReadyHD, readyNum, totalNum))
end

-- Original source @SafeHouseTipsHD.lua, lines 498-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_ShowReady]
SafeHouseTipsHD.ShowReady = function(self)
  self._wtTextState:SetText(Config.Loc.MatchTipsReadyHD)
end

-- Original source @SafeHouseTipsHD.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_ShowNotReady]
SafeHouseTipsHD.ShowNotReady = function(self)
  self._wtTextState:SetText(Config.Loc.MatchTipsNotReadyHD)
end

-- Original source @SafeHouseTipsHD.lua, lines 506-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_IsOnHUD]
SafeHouseTipsHD.IsOnHUD = function(self)
  return Facade.UIManager:GetStackUICount() == 0 and not Module.CommonBar:IsChangingPrimaryTab()
end

-- Original source @SafeHouseTipsHD.lua, lines 510-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_HideTips]
SafeHouseTipsHD.HideTips = function(self)
  loginfo("SafeHouseTipsHD:_HideTips")
  self:Hide()
  self._styleState = ETipsStyleState.Hidden
end

-- Original source @SafeHouseTipsHD.lua, lines 517-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_RefreshState]
SafeHouseTipsHD.RefreshState__L517_626 = function(self)
  self:_RemoveShortcut()
  self:_StopMatchTime()
  if self:_IsMapSelected() and (Server.MatchServer:GetIsMatching() or Server.MatchServer:GetIsWaitForGotoGame()) and Server.TeamServer:GetTeamNum() <= 1 or Server.TeamServer:GetTeamNum() > 1 then
    loginfo("SafeHouseTipsHD:_RefreshState hasMapOrTeamNum>1")
    if self:_IsOnHUD() or self._prepareJoinMatch or Server.MatchServer:GetIsMatching() then
      local bNewPlayerMatchFinished = Server.GuideServer:IsNewPlayerMatchFinished()
      loginfo("SafeHouseTipsHD:_RefreshState Show", bNewPlayerMatchFinished, Server.GuideServer.FlagEnableGuide)
      if Server.IrisSafeHouseServer.bIsInRange then
        self:_HideTips()
      elseif Server.GuideServer.FlagEnableGuide and bNewPlayerMatchFinished or true or Module.BattlefieldEntry:IsInMPLobby() then
        self:Show()
      else
        self:_HideTips()
      end
    end
    self:_ShowMapName()
    local TeamSvr = Server.TeamServer
    local MatchSvr = Server.MatchServer
    if self._prepareJoinMatch then
      loginfo("SafeHouseTipsHD:_RefreshState _prepareJoinMatch")
      self:_ShowMatchSuccess()
      self:_ChangeStyleState(ETipsStyleState.PrepareJoin)
    elseif MatchSvr:GetIsMatching() then
      loginfo("SafeHouseTipsHD:_RefreshState Matching")
      if Server.TeamServer:GetTeamNum() > 1 then
        local readyNum, totalNum = self:_GetReadyAndTotalNum()
        self:_ShowReadyNum(readyNum, totalNum)
      else
        self:_HideReadyNum()
      end
      self:_ShowMatchTime()
      if not TeamSvr:IsInTeam() or TeamSvr:IsCaptial() then
        self:_AddShortcut(shotCutType.cancel)
      end
      self:_ChangeStyleState(ETipsStyleState.Matching)
    elseif self:_IsOnHUD() then
      loginfo("SafeHouseTipsHD:_RefreshState OnHUD")
      self:_ChangeStyleState(ETipsStyleState.MapSelected)
      local bgCanvas = self:Wnd("CanvasPanel_213", UIWidgetBase)
      if bgCanvas then
        bgCanvas:SetRenderScale(FVector2D(1, 1))
      end
      if Server.TeamServer:GetTeamNum() > 1 then
        local readyNum, totalNum = self:_GetReadyAndTotalNum()
        self:_ShowReadyNum(readyNum, totalNum)
        if self:_IsMapSelected() then
          self:_ShowWaiting()
          if Server.TeamServer:IsCaptial() then
            self:_AddShortcut(shotCutType.quitAction)
          elseif Server.TeamServer:IsReady() then
            self:_AddShortcut(shotCutType.cancel)
          end
        else
          self:_HideWaiting()
        end
      else
        self:_HideWaiting()
        self:_HideReadyNum()
        self:_AddShortcut(shotCutType.quitAction)
      end
    else
      loginfo("SafeHouseTipsHD:_RefreshState _HideTips")
      self:_HideTips()
    end
  else
    loginfo("SafeHouseTipsHD:_RefreshState _HideTips1")
    self:_HideTips()
  end
end

-- Original source @SafeHouseTipsHD.lua, lines 628-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:_CloseSelf]
SafeHouseTipsHD.CloseSelf = function(self)
  loginfo("SafeHouseTipsHD:_CloseSelf")
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
    Module.IrisSafeHouse:SetMatchTipsHD(nil)
  else
    Module.BattlefieldEntry:SetMatchTipsHD(nil)
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @SafeHouseTipsHD.lua, lines 639-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.Tips.SafeHouseTipsHD][string:OnAnimFinished]
SafeHouseTipsHD.OnAnimFinished = function(self, anim)
  loginfo("SafeHouseTipsHD:OnAnimFinished")
  if anim == self.Anima_MatchSuccessful then
    loginfo("SafeHouseTipsHD:OnAnimFinished Anima_MatchSuccessful")
    if self._fShowMatchReadyCallback then
      self._fShowMatchReadyCallback(self._solRoomTeamRes)
    end
    self:_CloseSelf()
  end
end

return SafeHouseTipsHD
