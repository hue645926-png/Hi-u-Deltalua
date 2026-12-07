-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic
-- Debug sources: @LobbyBHDEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDEventLogic = {}

-- Original source @LobbyBHDEventLogic.lua, lines 16-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:AddLobbyListeners]
LobbyBHDEventLogic.AddLobbyListeners = function()
  LuaGlobalEvents.evtDFIsConnectBHDChanged:AddListener(LobbyBHDEventLogic._OnBHDIsExistChangedPost1)
  LuaGlobalEvents.evtDFConnectBHDStageChanged:AddListener(LobbyBHDEventLogic._OnBHDConnectStageChangedPost2)
  LuaGlobalEvents.evtDFHeartBeatStateChanged:AddListener(LobbyBHDEventLogic._OnBHDHeartBeatStateChangedPost3)
  Server.TeamServer.Events.evtJoinTeam:AddListener(LobbyBHDEventLogic._OnJoinTeam)
  Server.TeamServer.Events.evtYouAreKicked:AddListener(LobbyBHDEventLogic._OnKickedTeam)
  Server.AccountServer.Events.evtPlayerStateCodeChanged:AddListener(LobbyBHDEventLogic._OnPlayerStateCodeChanged)
  Module.Reconnect.Config.Events.evtOnCancelReconnectMatchRes:AddListener(LobbyBHDEventLogic._OnCancelReconnectMatchRes)
  Module.LobbyBHD.Config.Events.evtLobbyBHDReconnectDS:AddListener(LobbyBHDEventLogic._OnLobbyBHDReconnectDS)
  Server.MatchServer.Events.evtMatchCannotReconnect:AddListener(LobbyBHDEventLogic._OnMatchCannotReconnect)
  Server.MatchServer.Events.evtEndMatching:AddListener(LobbyBHDEventLogic._OnEndMatching)
  Server.MatchServer.Events.evtGotoInGame:AddListener(LobbyBHDEventLogic._OnGotoInGame)
  Server.MatchServer.Events.evtLaunchUE5:AddListener(LobbyBHDEventLogic._OnLaunchUE5_Step1)
  Server.MatchServer.Events.evtPrepareJoinMatch:AddListener(LobbyBHDEventLogic._OnPrepareJoinMatch)
  Server.TeamServer.Events.evtLaunchUE5:AddListener(LobbyBHDEventLogic._OnLaunchUE5_Step1)
  Server.MatchServer.Events.evtJoinBHDGame:AddListener(LobbyBHDEventLogic._OnJoinBHDGameDS_Step2)
  Server.BHDServer.Events.evtBHDMatchStateChanged:AddListener(LobbyBHDEventLogic._OnBHDMatchStateChanged)
end

-- Original source @LobbyBHDEventLogic.lua, lines 42-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:RemoveLobbyListeners]
LobbyBHDEventLogic.RemoveLobbyListeners = function(...)
  LuaGlobalEvents.evtDFIsConnectBHDChanged:RemoveListener(LobbyBHDEventLogic._OnBHDIsExistChangedPost1)
  LuaGlobalEvents.evtDFConnectBHDStageChanged:RemoveListener(LobbyBHDEventLogic._OnBHDConnectStageChangedPost2)
  LuaGlobalEvents.evtDFHeartBeatStateChanged:RemoveListener(LobbyBHDEventLogic._OnBHDHeartBeatStateChangedPost3)
  Server.TeamServer.Events.evtJoinTeam:RemoveListener(LobbyBHDEventLogic._OnJoinTeam)
  Server.TeamServer.Events.evtYouAreKicked:RemoveListener(LobbyBHDEventLogic._OnKickedTeam)
  Server.AccountServer.Events.evtPlayerStateCodeChanged:RemoveListener(LobbyBHDEventLogic._OnPlayerStateCodeChanged)
  Module.Reconnect.Config.Events.evtOnCancelReconnectMatchRes:RemoveListener(LobbyBHDEventLogic._OnCancelReconnectMatchRes)
  Module.LobbyBHD.Config.Events.evtLobbyBHDReconnectDS:RemoveListener(LobbyBHDEventLogic._OnLobbyBHDReconnectDS)
  Server.MatchServer.Events.evtMatchCannotReconnect:RemoveListener(LobbyBHDEventLogic._OnMatchCannotReconnect)
  Server.MatchServer.Events.evtEndMatching:RemoveListener(LobbyBHDEventLogic._OnEndMatching)
  Server.MatchServer.Events.evtGotoInGame:RemoveListener(LobbyBHDEventLogic._OnGotoInGame)
  Server.MatchServer.Events.evtLaunchUE5:RemoveListener(LobbyBHDEventLogic._OnLaunchUE5_Step1)
  Server.MatchServer.Events.evtPrepareJoinMatch:RemoveListener(LobbyBHDEventLogic._OnPrepareJoinMatch)
  Server.TeamServer.Events.evtLaunchUE5:RemoveListener(LobbyBHDEventLogic._OnLaunchUE5_Step1)
  Server.MatchServer.Events.evtJoinBHDGame:RemoveListener(LobbyBHDEventLogic._OnJoinBHDGameDS_Step2)
  Server.BHDServer.Events.evtBHDMatchStateChanged:RemoveListener(LobbyBHDEventLogic._OnBHDMatchStateChanged)
end

-- Original source @LobbyBHDEventLogic.lua, lines 70-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnJoinTeam]
LobbyBHDEventLogic.OnJoinTeam = function()
  if Server.TeamServer:IsInTeam() and not Module.LobbyBHD.Field:GetTeamPanelHandle() then
    LobbyBHDViewLogic.JumpToMainPanel()
    LobbyBHDViewLogic.ShowTeamPanel()
  end
end

-- Original source @LobbyBHDEventLogic.lua, lines 79-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnKickedTeam]
LobbyBHDEventLogic.OnKickedTeam = function()
  if Module.LobbyBHD.Field:GetTeamPanelHandle() then
    LobbyBHDViewLogic.CloseTeamPanelProcess()
  end
  LobbyBHDViewLogic.JumpToMainPanel()
end

-- Original source @LobbyBHDEventLogic.lua, lines 87-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:StartEnterLobbyBHD]
LobbyBHDEventLogic.StartEnterLobbyBHD = function()
  loginfo("LobbyBHDEventLogic.StartEnterLobbyBHD")

  local function fEnterStacks()
    loginfo("LobbyBHDGameFlowLogic fEnterStacks")
    Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.EnterBHDLobby)
    LobbyBHDEventLogic.OnEnterBHDOpenUI()
  end

  trycall(LobbyBHDEventLogic.CheckIsPlayBHDVedio, LobbyBHDLogic.PlayBHDBGM)
  Module.CommonBar:ShowBottomBar(fEnterStacks)
  Module.CommonBar:ShowTopBar()
  LobbyBHDEventLogic._TryReLaunchWithReconnect()
end

-- Original source @LobbyBHDEventLogic.lua, lines 107-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:OnEnterBHDOpenUI]
LobbyBHDEventLogic.OnEnterBHDOpenUI = function()
  if Server.AccountServer:IsInTeam() then
    if Server.TeamServer:IsInTeam() then
      loginfo("LobbyBHDEventLogic.StartEnterLobbyBHD Server.TeamServer:IsInTeam = true 在队伍中")
      local curTeamMode = Server.TeamServer:GetTeamMatchMode()
      if curTeamMode.game_mode == MatchGameMode.BlackHawkDown then
        loginfo("LobbyBHDEventLogic.StartEnterLobbyBHD Server.TeamServer:IsInTeam = true 打开队伍界面")
        LobbyBHDViewLogic.BatchShowMainAndTeamPanel()
        local EBHDModeType = Module.LobbyBHD.Config.EBHDModeType
        Module.LobbyBHD.Field:SetCurSelectedModeType(EBHDModeType.Cooperate)
      else
        logerror("LobbyBHDEventLogic.OnEnterBHDOpenUI 当前队伍所在模式非BHD！强制退队！直接打开BHD大厅")
        editordump(curTeamMode)
        Server.TeamServer:ExitTeam()
        Module.LobbyBHD:ShowMainPanel()
      end
    else
      Module.LobbyBHD:ShowMainPanel()
      loginfo("LobbyBHDEventLogic.StartEnterLobbyBHD Server.TeamServer:IsInTeam = false 当前不在队伍中")
      Server.TeamServer.Events.evtTeamInfosUpdated:AddListener(LobbyBHDEventLogic._OnTeamInfosUpdated)
    end
  else
    local matchModeInfo = Server.MatchServer:GetMatchModeInfo()
    editordump(matchModeInfo)
    loginfo("LobbyBHDEventLogic.StartEnterLobbyBHD isSoloOpend", Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemBHDSolo) == EFirstLockResult.Open)
    if matchModeInfo and matchModeInfo.game_mode and matchModeInfo.game_mode == MatchGameMode.BlackHawkDown and Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemBHDSolo) == EFirstLockResult.Open then
      loginfo("LobbyBHDEventLogic.StartEnterLobbyBHD Server.AccountServer:IsInTeam = false 当前不在队伍中 但有对局模式 打开章节界面")
      LobbyBHDViewLogic.BatchShowMainAndChapterPanel()
      local EBHDModeType = Module.LobbyBHD.Config.EBHDModeType
      Module.LobbyBHD.Field:SetCurSelectedModeType(EBHDModeType.SingleStart)
    else
      loginfo("LobbyBHDEventLogic.StartEnterLobbyBHD Server.AccountServer:IsInTeam = false 当前不在队伍中 且没有对局模式 正常打开")
      Module.LobbyBHD:ShowMainPanel()
    end
  end
end

-- Original source @LobbyBHDEventLogic.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:StartLeaveLobbyBHD]
LobbyBHDEventLogic.StartLeaveLobbyBHD = function()
  loginfo("LobbyBHDGameFlowLogic.StartLeaveLobbyBHD")
end

-- Original source @LobbyBHDEventLogic.lua, lines 148-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnTeamInfosUpdated]
LobbyBHDEventLogic.OnTeamInfosUpdated = function()
  if Server.TeamServer:IsInTeam() then
    local curTeamMode = Server.TeamServer:GetTeamMatchMode()
    if curTeamMode.game_mode == MatchGameMode.BlackHawkDown then
      LobbyBHDViewLogic.ShowTeamPanel()
    end
  end
  Server.TeamServer.Events.evtTeamInfosUpdated:RemoveListener(LobbyBHDEventLogic._OnTeamInfosUpdated)
end

-- Original source @LobbyBHDEventLogic.lua, lines 158-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnBHDMatchStateChanged]
LobbyBHDEventLogic.OnBHDMatchStateChanged = function(state)
  if state == EBHDQuickJoinMatchState.Matched and not Module.LobbyBHD.Field:GetBHDJoinTipHandle() and not Module.LobbyBHD.Field:GetTeamPanelHandle() then
    LobbyBHDViewLogic.ShowTeamPanel()
  end
  loginfo("LobbyBHDEventLogic._OnBHDMatchStateChanged state = ", state)
end

-- Original source @LobbyBHDEventLogic.lua, lines 171-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:CheckIsPlayBHDVedio]
LobbyBHDEventLogic.CheckIsPlayBHDVedio = function(fOnFinishCallback)
  Module.Guide:SendGuideSpecLog(Module.Guide.Config.ESpecCommonEventLogId.BHDDescVedioEnd)
  Module.LobbyBHD.Config.Events.evtMainPanelOpen:Invoke()
  if fOnFinishCallback then
    fOnFinishCallback()
  end
end

-- Original source @LobbyBHDEventLogic.lua, lines 209-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnLaunchUE5_Step1]
LobbyBHDEventLogic.OnLaunchUE5_Step1 = function()
  local VNCheckResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemAgeRestrictionSign)
  local launchArgs = {
    PlayerUID = Server.AccountServer:GetPlayerIdStr(),
    PlayerName = Server.RoleInfoServer.nickName,
    CampaignId = Server.GameModeServer:GetMapID(),
    bIsRegionVietnam = IsBuildRegionGA() and Server.SDKInfoServer:IsRegionVietnam(),
    bIsOpenVNWarning = VNCheckResult == EFirstLockResult.Open,
    bIsSingleProcType = IsConsole()
  }
  local extraParams = Module.LobbyBHD.Field:GetLaunchArgsExtraParams()
  if extraParams and type(extraParams) == "string" then
    launchArgs.ExtraParams = extraParams
  end
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  if not bhdGameController:GetDFExhibition() then
    if extraParams and type(extraParams) == "string" then
      logwarning("[BHD断线重连 - DisableInput ProcessSleeping - BHDGameController Step1] 带额外参数启动 _OnLaunchUE5_Step1 extraParams:", extraParams)
    else
      logwarning("[BHD断线重连 - DisableInput ProcessSleeping - BHDGameController Step1] LobbyBHDEventLogic._OnLaunchUE5_Step1")
    end
    local curMainPanelHandle = Module.LobbyBHD.Field:GetBHDMatchTipHandle()
    if not curMainPanelHandle then
      LobbyBHDViewLogic.ShowLobbyBHDMatchTip()
    end
    LobbyBHDEventLogic._InternalLaunchUE5(launchArgs)
  else
    logwarning("[BHD断线重连 - DisableInput ProcessSleeping - BHDGameController Step1] LobbyBHDEventLogic UE5 已经启动，无需再次Launch")
  end
  Facade.SoundManager:StopBGM()
end

-- Original source @LobbyBHDEventLogic.lua, lines 251-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_InternalLaunchUE5]
LobbyBHDEventLogic.InternalLaunchUE5 = function(launchArgs)
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    local downloadPath = BHDHelperTool:GetReleaseBHDPath()
    downloadPath = setdefault(downloadPath, BHDHelperTool.GetTestBHDPath())
    bhdGameController:LaunchUE5(launchArgs, downloadPath)
  else
    bhdGameController:LaunchUE5(launchArgs, BHDHelperTool.GetTestBHDPath())
  end
  Facade.UIManager:DisableInput(EInputChangeReason.ProcessSleeping)
end

-- Original source @LobbyBHDEventLogic.lua, lines 269-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnJoinBHDGameDS_Step2]
LobbyBHDEventLogic.OnJoinBHDGameDS_Step2 = function(bhdArgs)
  if not Server.BHDServer:GetIsReEnterInGame() then
    loginfo("[BHD断线重连 - BHDGameController Step2] LobbyBHDEventLogic._OnJoinBHDGameDS_Step2")
  else
    loginfo("[BHD断线重连 - BHDGameController Step2][ BHD重试|下一关 DS核心流程 - DSNtf 03] LobbyBHDEventLogic._OnJoinBHDGameDS_Step2")
  end
  if not bhdArgs then
    logerror("LobbyBHDEventLogic._OnJoinBHDGameDS_Step2 bhdArgs is nil")
    return
  end
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  bhdGameController:CacheDSMessage(bhdArgs)
  local bIsNeedReconnect = Module.LobbyBHD.Field:GetIsNeedReconnect()
  if not bIsNeedReconnect then
    Module.LobbyBHD.Field:SetCachedBHDArgs(bhdArgs)
  end
end

-- Original source @LobbyBHDEventLogic.lua, lines 286-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnBHDHeartBeatStart_Step3]
LobbyBHDEventLogic.OnBHDHeartBeatStart_Step3 = function(bHeartBeat)
  if bHeartBeat then
    loginfo("[BHD断线重连 - BHDGameController Step3] LobbyBHDEventLogic._OnBHDHeartBeatStart_Step3", bHeartBeat)
  else
    loginfo("[BHD断线重连 - BHDGameController Step3] LobbyBHDEventLogic._OnBHDHeartBeatEnd_Step3", bHeartBeat)
  end
end

-- Original source @LobbyBHDEventLogic.lua, lines 294-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnBackUE4_Step4]
LobbyBHDEventLogic.OnBackUE4_Step4 = function()
  logwarning("[BHD断线重连 - EnableInput ProcessSleeping - BHDGameController Step4] LobbyBHDEventLogic._OnBackUE4_Step4")
  Facade.UIManager:EnableInput(EInputChangeReason.ProcessSleeping)
  Server.BHDServer:ReqBHDGetChapterList(LobbyBHDLogic.PlayBHDBGM)
  Server.BHDServer:ReqRewardsInfo()
  if Server.AccountServer:IsInTeam() or not not Server.TeamServer:IsInTeam() then
    Server.TeamServer:UpdateTeamInfos(nil, nil, false)
  end
  Module.LobbyBHD.Config.Events.evtBackUE4:Invoke()
  LobbyBHDViewLogic.CloseLobbyBHDMatchTip()
end

-- Original source @LobbyBHDEventLogic.lua, lines 307-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnConfirmReLaunch_Step5]
LobbyBHDEventLogic.OnConfirmReLaunch_Step5 = function()
  loginfo("[BHD断线重连 - BHDGameController Step5] LobbyBHDEventLogic._OnConfirmReLaunch_Step5 Server.MatchServer:ReqPlayerStateBHDCheck()")

  local function fOnBHDLastSettlementInfo(isSuccess, lastSettlementInfo)
    local titleStr
    if isSuccess and lastSettlementInfo.roomId ~= 0 then
      loginfo("[BHD断线重连 - BHDGameController Step5] LobbyBHDEventLogic._OnConfirmReLaunch_Step5 获取上一局结算信息成功 roomId, teamId", lastSettlementInfo.roomId, lastSettlementInfo.record.team_id)
      titleStr = Module.Reconnect.Config.Loc.ReconnectFailedConfirmSavedBHD
    else
      loginfo("[BHD断线重连 - BHDGameController Step5] LobbyBHDEventLogic._OnConfirmReLaunch_Step5 不存在合适的上一局结算信息")
      titleStr = Module.Reconnect.Config.Loc.ReconnectFailedConfirmBHD
    end
    if Server.BHDServer:CheckIsSettlementFinished(lastSettlementInfo.record.team_id, lastSettlementInfo.roomId) then
      loginfo("[BHD断线重连 - BHDGameController Step5] LobbyBHDEventLogic._OnConfirmReLaunch_Step5 上一局对于当前玩家已经结算完成，无需弹窗")
      LobbyBHDEventLogic._OnKeepBHDLobby_Step6(false)
      return
    end
    Module.GCloudSDK:ShowCommonTip(titleStr, Module.CommonTips.Config.Loc.BtnConfirm, Module.CommonTips.Config.Loc.BtnCancel, true, SafeCallBack(LobbyBHDEventLogic._OnConfirmReconnectFailed, nil, false), nil, true, false)
  end

  local function fOnPlayerStateBHDCheck(bInGame)
    if not bInGame then
      local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
      if bhdGameController.lastConnectBHDState == EDFConnectBHDState.BHDFinishCampaign and not Server.BHDServer:GetIsReEnterInGame() then
        logerror("[ReconnectLogic - BHD断线重连] 成功结算, 回到大厅无需弹窗，提示对局结束 *** no SecondConfirmCancelReconnect")
        LobbyBHDEventLogic._OnKeepBHDLobby_Step6(false)
      elseif bhdGameController.lastDFKillBHDReason == EDFKillBHDReason.PrePSOCompile then
        logerror("[ReconnectLogic - BHD断线重连] 着色器进程, 回到大厅无需弹窗，提示对局结束 *** no SecondConfirmCancelReconnect")
        LobbyBHDEventLogic._OnKeepBHDLobby_Step6(false)
      else
        logerror("[ReconnectLogic - BHD断线重连] 不可重连确认弹窗 *** no SecondConfirmCancelReconnect")
        Server.BHDServer:DoReqBHDLastSettlementInfo(fOnBHDLastSettlementInfo)
      end
    end
  end

  Module.Reconnect:TryClearBHDTipViewOnly()
  Server.MatchServer:ReqPlayerStateBHDCheck(fOnPlayerStateBHDCheck)
end

-- Original source @LobbyBHDEventLogic.lua, lines 360-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnKeepBHDLobby_Step6]
LobbyBHDEventLogic.OnKeepBHDLobby_Step6 = function(bReconnectedFailed)
  bReconnectedFailed = setdefault(bReconnectedFailed, false)
  if bReconnectedFailed and Server.TeamServer:IsInTeam() then
    Server.TeamServer:ExitTeam()
    loginfo("[BHD断线重连 - BHDGameController Step6] LobbyBHDEventLogic._OnKeepBHDLobby_Step6 bReconnectedFailed Server.TeamServer:ExitTeam()")
  else
    loginfo("[BHD断线重连 - BHDGameController Step6] LobbyBHDEventLogic._OnKeepBHDLobby_Step6 回到原来房间（可能是队伍也可能单人）")
  end
  if not bReconnectedFailed then
    logwarning("[BHD断线重连 - BHDGameController Step6] 尝试终止旧的断线重连流程 *** LobbyBHDEventLogic._OnKeepBHDLobby_Step6 IsReconnect:", Server.MatchServer:IsReconnect())
    Module.LobbyBHD.Field:SetReconnectBHDArgs(nil)
    local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
    if bhdGameController:GetDFExhibition() then
      Module.LobbyBHD:KillUE5(EDFKillBHDReason.ConnectDSFinalFailed)
      loginfo("[LobbyBHDReconnectLogic - BHD断线重连]  流程触发取消 *** 不在重连 无需取消 Module.ReconnectModule:CancelReconnect() KillUE5")
    else
      loginfo("[LobbyBHDReconnectLogic - BHD断线重连]  流程触发取消 *** 不在重连 无需取消 Module.ReconnectModule:CancelReconnect()")
    end
    if Server.MatchServer:IsReconnect() then
      loginfo("[LobbyBHDReconnectLogic - BHD断线重连]  流程触发取消 *** 多余重连 即将取消 Module.ReconnectModule:CancelReconnect()")
      Module.Reconnect:CancelReconnect()
    end
  else
    loginfo("[LobbyBHDReconnectLogic - BHD断线重连]  无需流程触发取消 *** 当前弹窗已被交互取消")
  end
end

-- Original source @LobbyBHDEventLogic.lua, lines 395-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnBHDIsExistChangedPost1]
LobbyBHDEventLogic.OnBHDIsExistChangedPost1 = function(bConnectBHD)
  logwarning("[BHD断线重连 - _OnBHDIsExistChangedPost1] 通知1 *** LobbyBHDEventLogic._OnBHDIsExistChangedPost1 bConnectBHD", bConnectBHD)
  if not bConnectBHD then
    local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
    bhdGameController:ClearCacheDSMessage()
    LobbyBHDEventLogic._OnBackUE4_Step4()
  else
  end
end

-- Original source @LobbyBHDEventLogic.lua, lines 407-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnBHDConnectStageChangedPost2]
LobbyBHDEventLogic.OnBHDConnectStageChangedPost2 = function(eDFConnectBHDState)
  local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
  logwarning("[LobbyBHDEventLogic - BHD断线重连] 通知2 *** LobbyBHDEventLogic._OnBHDConnectStageChangedPost2", __DebugOnly_ConnectBHDStateName(eDFConnectBHDState))
  if eDFConnectBHDState == EDFConnectBHDState.WaitBHDStart then
    LobbyBHDGameFlowLogic.EnterGameFlow()
  elseif eDFConnectBHDState == EDFConnectBHDState.BHDStartSuccess then
    loginfo("LobbyBHDModule:SendPostInitData")
    LobbyBHDLogic.SendPostInitData()
    Module.LobbyBHD.Field:SetLaunchArgsExtraParams(nil)
    bhdGameController:ProcessProcWaitingDS(true)
  elseif eDFConnectBHDState == EDFConnectBHDState.BHDWaitNewDS then
    LobbyBHDGameFlowLogic.EnterGameFlow()
    logwarning("[ BHD重试|下一关 DS核心流程 - WaitNewDS 04] eDFConnectBHDState == EDFConnectBHDState.BHDWaitNewDS TrySendConnectDSMessage")
    bhdGameController:ProcessProcWaitingDS(true)
  elseif eDFConnectBHDState == EDFConnectBHDState.BHDConnectDSSuccess then
    loginfo("[LobbyBHDEventLogic - BHD断线重连] 连接DS成功 *** BHDConnectDSSuccess GetIsNeedReconnect", Module.LobbyBHD.Field:GetIsNeedReconnect())
    if Module.LobbyBHD.Field:GetIsNeedReconnect() then
      LobbyBHDReconnectLogic._SuccessConnectToBHDProcess()
    end
    if Server.BHDServer:GetIsReEnterInGame() then
      logwarning("[ BHD重试|下一关 DS核心流程 - DS Success 05] DS交接为 新DS成功 SetIsReEnterInGame false")
      Server.BHDServer:SetIsReEnterInGame(false)
    end
  elseif eDFConnectBHDState == EDFConnectBHDState.BHDConnectDSFailed then
    LobbyBHDEventLogic._TryReconnectDSOnly()
  elseif eDFConnectBHDState == EDFConnectBHDState.BHDFinishCampaign then
    logwarning("[ BHD重试|下一关 DS核心流程 - LastFinished 01] eDFConnectBHDState == EDFConnectBHDState.BHDFinishCampaign 完成上一局战役")
    bhdGameController:ProcessProcWaitingDS(false)
  elseif eDFConnectBHDState == EDFConnectBHDState.BHDProcLost or eDFConnectBHDState == EDFConnectBHDState.BHDProcCreateFailed or eDFConnectBHDState == EDFConnectBHDState.BHDKillProc then
    LobbyBHDEventLogic._OnConfirmReLaunch_Step5()
  end
  Module.LobbyBHD.Config.Events.evtBHDStageChanged:Invoke(eDFConnectBHDState)
end

-- Original source @LobbyBHDEventLogic.lua, lines 443-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnBHDHeartBeatStateChangedPost3]
LobbyBHDEventLogic.OnBHDHeartBeatStateChangedPost3 = function(bHeartBeat)
  loginfo("[LobbyBHDEventLogic - BHD断线重连] 通知3 *** LobbyBHDEventLogic._OnBHDHeartBeatStateChangedPost3", bHeartBeat)
  LobbyBHDEventLogic._OnBHDHeartBeatStart_Step3(bHeartBeat)
end

-- Original source @LobbyBHDEventLogic.lua, lines 449-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_TryReLaunchWithReconnect]
LobbyBHDEventLogic.TryReLaunchWithReconnect = function()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow ~= EGameFlowStageType.LobbyBHD then
    loginfo("[LobbyBHDEventLogic - BHD断线重连] 尝试拉起BHD（新的UE5进程)并连接一个已经启动的DS *** 当前GameFlow不是LobbyBHD")
    return
  end
  local bhdArgs = Module.LobbyBHD.Field:GetReconnectBHDArgs()
  local bIsNeedReconnect = Module.LobbyBHD.Field:GetIsNeedReconnect()
  if bhdArgs and bIsNeedReconnect then
    local reconnectTimes = Module.LobbyBHD.Field:GetBHDReconnectTimes()
    if reconnectTimes >= LobbyBHDReconnectLogic.MAX_RECONNECT_TIMES then
      LobbyBHDReconnectLogic._FailReconnectToBHDProcess()
      return
    end
    Server.MatchServer:GotoInGame()
    logwarning("[LobbyBHDEventLogic - BHD断线重连] 重连进行中 step1 *** LobbyBHDEventLogic._OnLaunchUE5_Step1(), reconnectTimes:", reconnectTimes)
    LobbyBHDEventLogic._OnLaunchUE5_Step1()
    logwarning("[LobbyBHDEventLogic - BHD断线重连] 重连进行中 step2 *** GotoInGame, _OnJoinBHDGameDS_Step2 bhdArgs:", bhdArgs.DsIp, bhdArgs.DsPort, bhdArgs.TokenId, "reconnectTimes:", reconnectTimes)
    LobbyBHDEventLogic._OnJoinBHDGameDS_Step2(bhdArgs)
    Module.LobbyBHD.Field:DeltaBHDReconnectTimes(1)
  elseif bIsNeedReconnect then
    Module.CommonTips:ShowSimpleTip(Module.LobbyBHD.Config.Loc.ReconnectFailedSimpleTip)
  end
end

-- Original source @LobbyBHDEventLogic.lua, lines 482-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_TryReconnectDSOnly]
LobbyBHDEventLogic.TryReconnectDSOnly = function()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow ~= EGameFlowStageType.LobbyBHD then
    loginfo("[LobbyBHDEventLogic - BHD断线重连] 尝试连接一个已经启动的DS *** 当前GameFlow不是LobbyBHD")
    return
  end
  local bhdArgs = Module.LobbyBHD.Field:GetReconnectBHDArgs()
  local bIsNeedReconnect = Module.LobbyBHD.Field:GetIsNeedReconnect()
  if bhdArgs and bIsNeedReconnect then
    local reconnectTimes = Module.LobbyBHD.Field:GetBHDReconnectTimes()
    if reconnectTimes >= LobbyBHDReconnectLogic.MAX_RECONNECT_TIMES then
      if Server.BHDServer:GetIsReEnterInGame() then
        logwarning("[ BHD重试|下一关 DS核心流程 - DS Failed 05] DS交接为新DS失败, 取消重连 SetIsReEnterInGame false")
        Server.BHDServer:SetIsReEnterInGame(false)
      end
      LobbyBHDReconnectLogic._FailReconnectToBHDProcess()
      return
    end
    logwarning("[LobbyBHDEventLogic - BHD断线重连] 重连进行中 step2 *** _OnJoinBHDGameDS_Step2 bhdArgs:", bhdArgs.DsIp, bhdArgs.DsPort, bhdArgs.TokenId, "reconnectTimes:", reconnectTimes)
    LobbyBHDEventLogic._OnJoinBHDGameDS_Step2(bhdArgs)
    Module.LobbyBHD.Field:DeltaBHDReconnectTimes(1)
  elseif bIsNeedReconnect then
    Module.CommonTips:ShowSimpleTip(Module.LobbyBHD.Config.Loc.ReconnectFailedSimpleTip)
    Module.LobbyBHD:KillUE5(EDFKillBHDReason.ConnectDSFinalFailed)
  else
    local cachedBHDArgs = Module.LobbyBHD.Field:GetCachedBHDArgs()
    if cachedBHDArgs then
      local cacheDSConnectTimes = Module.LobbyBHD.Field:GetBHDCacheDSConnectTimes()
      if cacheDSConnectTimes >= LobbyBHDEventLogic.CACHED_DS_CONNECT_TIMES_MAX then
        logwarning("[ BHD重试|下一关 DS核心流程 - DS Failed 05] 缓存DS连接次数超过最大次数, 不再触发UE5再次连接DS")
        Module.LobbyBHD:KillUE5(EDFKillBHDReason.ConnectDSFinalFailed)
        return
      end
      logwarning("[BHD断线重连 - BHD重试|下一关 DS核心流程 - DS Failed 05] 触发UE5再次连接DS进行中 step2 *** bhdArgs:", cachedBHDArgs.DSIp, cachedBHDArgs.DSPort, cachedBHDArgs.TokenId)
      Module.CommonTips:ShowSimpleTip(Module.LobbyBHD.Config.Loc.ConnectDSFailedSimpleTip)
      LobbyBHDEventLogic._OnJoinBHDGameDS_Step2(cachedBHDArgs)
    else
      Module.LobbyBHD:KillUE5(EDFKillBHDReason.ConnectDSFinalFailed)
    end
  end
end

-- Original source @LobbyBHDEventLogic.lua, lines 534-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnPlayerStateCodeChanged]
LobbyBHDEventLogic.OnPlayerStateCodeChanged = function(playerStateCode)
end

-- Original source @LobbyBHDEventLogic.lua, lines 538-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnStartMatching]
LobbyBHDEventLogic.OnStartMatching = function()
  LobbyBHDViewLogic.ShowLobbyBHDMatchTip()
end

-- Original source @LobbyBHDEventLogic.lua, lines 548-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnGotoInGame]
LobbyBHDEventLogic.OnGotoInGame = function()
end

-- Original source @LobbyBHDEventLogic.lua, lines 552-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnCancelReconnectMatchRes]
LobbyBHDEventLogic.OnCancelReconnectMatchRes = function()
  LobbyBHDEventLogic._OnKeepBHDLobby_Step6(true)
end

-- Original source @LobbyBHDEventLogic.lua, lines 562-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnLobbyBHDReconnectDS]
LobbyBHDEventLogic.OnLobbyBHDReconnectDS = function()
  LobbyBHDEventLogic._TryReLaunchWithReconnect()
end

-- Original source @LobbyBHDEventLogic.lua, lines 569-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDEventLogic][string:_OnPrepareJoinMatch]
LobbyBHDEventLogic.OnPrepareJoinMatch = function()
  loginfo("BHDHelperTool _OnPrepareJoinMatch")
  LobbyBHDViewLogic.ShowLobbyBHDMatchTip()
end

return LobbyBHDEventLogic
