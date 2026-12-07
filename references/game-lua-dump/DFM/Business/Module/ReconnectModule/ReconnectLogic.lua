-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReconnectModule.ReconnectLogic
-- Debug sources: @ReconnectLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReconnectLogic = {}

-- Original source @ReconnectLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:StopDsCountTimer].<upvalue:log>
ReconnectLogic.StopDsCountTimer = function(...)
  loginfo("[ReconnectLogic]", ...)
end

-- Original source @ReconnectLogic.lua, lines 22-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:AddEventListener]
ReconnectLogic.AddEventListener = function()
  Module.Login.Config.Events.evtOnLoginSuccess:AddListener(this._OnLoginSuccess)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(this._OnRelayConnected)
  Server.TeamServer.Events.evtMatchAllocTriggerReconnect:AddListener(this._CheckStatetoReconnect)
  Server.MatchServer.Events.evtMatchCheckTriggerReconnect:AddListener(this._CheckStatetoReconnect)
end

-- Original source @ReconnectLogic.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:RemoveEventListener]
ReconnectLogic.RemoveEventListener = function()
  Module.Login.Config.Events.evtOnLoginSuccess:RemoveListener(this._OnLoginSuccess)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(this._OnRelayConnected)
  Server.TeamServer.Events.evtMatchAllocTriggerReconnect:RemoveListener(this._CheckStatetoReconnect)
  Server.MatchServer.Events.evtMatchCheckTriggerReconnect:RemoveListener(this._CheckStatetoReconnect)
end

-- Original source @ReconnectLogic.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:_OnLoginSuccess]
ReconnectLogic.OnLoginSuccess = function()
  logerror("[ReconnectLogic] onLoginSuccess")
  ReconnectLogic.StartDsCountTimer()
end

-- Original source @ReconnectLogic.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:_OnRelayConnected]
ReconnectLogic.OnRelayConnected = function()
  logerror("[ReconnectLogic] _OnRelayConnected")
  ReconnectLogic._CheckStatetoReconnect(nil, true)
end

-- Original source @ReconnectLogic.lua, lines 49-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:_CheckStatetoReconnect]
ReconnectLogic.CheckStatetoReconnect = function(bForceOpenReconnectPanel, bCheckMatchingState)
  logerror("[ReconnectLogic] _CheckStatetoReconnect", bForceOpenReconnectPanel, bCheckMatchingState)

  local function f(res)
    if bCheckMatchingState and (not Server.AccountServer:IsPlayerInMatching() and Server.MatchServer:GetIsMatching() or res.State == GlobalPlayerStateEnums.EPlayerState_Online) then
      Server.MatchServer:EndMatching()
    end
    local bServerInGame = Server.AccountServer:IsPlayerInGame()
    local bClientInGame = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game
    logerror("[ReconnectLogic] _CheckStatetoReconnect status: bServerInGame - bClientInGame - PlayerState", bServerInGame, bClientInGame, Server.AccountServer:GetPlayerState())
    if bServerInGame and not bClientInGame then
      this.OpenReconnectPanel(bForceOpenReconnectPanel)
    elseif Server.AccountServer:IsInPickHeroStage() and Server.MatchServer:GetDsRoomId() ~= res.DsRoomID then
      Server.MatchServer:ReqReconnectPickHeroStage()
    end
  end

  Server.AccountServer:GetStateInfo(f)
end

-- Original source @ReconnectLogic.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:CheckIsInGame]
ReconnectLogic.CheckIsInGame = function()
  return Server.AccountServer:IsPlayerInGame()
end

-- Original source @ReconnectLogic.lua, lines 79-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:OpenReconnectPanel]
ReconnectLogic.OpenReconnectPanel = function(bForceOpenReconnectPanel)
  if this._IsResourceDownload() == false then
    logerror("[ReconnectLogic] do not show, because no resource download")
    this._OpenNoResPanel()
    return
  end
  local DFMGameLoadingManager = import("DFMGameLoadingManager").GetGameLoadingManager(GetGameInstance())
  if DFMGameLoadingManager and DFMGameLoadingManager:IsLoading() and not bForceOpenReconnectPanel then
    logerror("[ReconnectLogic] do not show, because is loading now")
    return
  else
    local bInBHDGame = Facade.GameFlowManager:CheckIsInBHDGame()
    local bInReconnect = Server.MatchServer:IsReconnect()
    logwarning("[ReconnectLogic] do not show check bhd state MatchServer:IsReconnect:", bInReconnect, "  bInBHDGame:", bInBHDGame)
    if bInBHDGame then
      logerror("[ReconnectLogic] do not show, because is bhd starting now")
      return
    end
  end
  logerror("[ReconnectLogic] close all pop ui")
  Facade.UIManager:CloseAllPopUI()
  this.TryClearBHDTipView()
  logerror("[ReconnectLogic] open reconnect panel now")
  local matchModeInfo = Server.MatchServer:GetMatchModeInfo()
  local matchModeConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
  local mapName = ""
  logerror("[ReconnectLogic]OpenReconnectPanel  GameMode:  " .. tostring(matchModeInfo.game_mode))
  if matchModeInfo and matchModeInfo.match_mode_id and matchModeConfig[matchModeInfo.match_mode_id] then
    mapName = Module.GameMode:GetStandardMapNameByMatchModeId(matchModeInfo.match_mode_id)
  elseif matchModeInfo.game_mode == MatchGameMode.BlackHawkDown then
    mapName = Module.Reconnect.Config.Loc.ChapterBHDName
    loginfo("[ReconnectLogic - BHD断线重连] 准备重连 ***OpenReconnectPanel mapName", mapName)
  else
    logerror("[ReconnectLogic] get mapName failed", matchModeInfo and matchModeInfo.match_mode_id or "matchModeInfo not valid")
  end
  if matchModeInfo.game_mode == MatchGameMode.BlackHawkDown then
    local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if curGameFlow ~= EGameFlowStageType.ModeHall and curGameFlow ~= EGameFlowStageType.LobbyBHD then
      loginfo("[ReconnectLogic - BHD断线重连] 准备重连 ***当前GameFlow不处理BlackHawkDown", curGameFlow)
      return
    else
      loginfo("[ReconnectLogic - BHD断线重连] 准备重连 ***OpenReconnectPanel", curGameFlow)
    end
  end
  local bHaveSecondConfirm = true
  if matchModeInfo then
    if matchModeInfo.match_mode_id == Server.GuideServer.NewPlayerGuideMatchModeId then
      bHaveSecondConfirm = false
    elseif matchModeInfo.game_mode == MatchGameMode.TDMGameMode then
      bHaveSecondConfirm = false
    elseif matchModeInfo.game_mode == MatchGameMode.BlackHawkDown then
      bHaveSecondConfirm = false
    end
  end
  local ReconnectConfirm = Module.Reconnect.Config.Loc.ReconnectConfirm
  if (IsXboxSeries() or IsPS5Family()) and Server.RoleInfoServer:HasCrossPlayPrivilegeChanged() then
    ReconnectConfirm = Module.Reconnect.Config.Loc.ReconnectConfirmAfterCrossPlayPermissionChange
  end
  if bHaveSecondConfirm then
    if IsPS5Family() then
      Timer.DelayCall(0.5, function()
        Module.GCloudSDK:ShowCommonTip(string.format(ReconnectConfirm, mapName or Module.Reconnect.Config.Loc.ReconnectName), Module.Reconnect.Config.Loc.ConfirmReconnectTxt, Module.Reconnect.Config.Loc.CancelReconnectTxt, false, SafeCallBack(this.ConfirmReconnect, nil, true), SafeCallBack(this.SecondConfirmCancelReconnect, nil, false, "RefuseMsg"), true, false)
      end)
    else
      Module.GCloudSDK:ShowCommonTip(string.format(ReconnectConfirm, mapName or Module.Reconnect.Config.Loc.ReconnectName), Module.Reconnect.Config.Loc.ConfirmReconnectTxt, Module.Reconnect.Config.Loc.CancelReconnectTxt, false, SafeCallBack(this.ConfirmReconnect, nil, true), SafeCallBack(this.SecondConfirmCancelReconnect, nil, false, "RefuseMsg"), true, false)
    end
  elseif matchModeInfo.game_mode ~= MatchGameMode.BlackHawkDown then
    logerror("[ReconnectLogic] no SecondConfirmCancelReconnect")
    if IsPS5Family() then
      Timer.DelayCall(0.5, function()
        Module.GCloudSDK:ShowCommonTip(string.format(Module.Reconnect.Config.Loc.ReconnectConfirm, mapName or Module.Reconnect.Config.Loc.ReconnectName), Module.Reconnect.Config.Loc.ConfirmReconnectTxt, Module.Reconnect.Config.Loc.CancelReconnectTxt, false, SafeCallBack(this.ConfirmReconnect, nil, true), SafeCallBack(this.CancelReconnect, nil, false, "RefuseMsg"), true, false)
      end)
    else
      Module.GCloudSDK:ShowCommonTip(string.format(Module.Reconnect.Config.Loc.ReconnectConfirm, mapName or Module.Reconnect.Config.Loc.ReconnectName), Module.Reconnect.Config.Loc.ConfirmReconnectTxt, Module.Reconnect.Config.Loc.CancelReconnectTxt, false, SafeCallBack(this.ConfirmReconnect, nil, true), SafeCallBack(this.CancelReconnect, nil, false, "RefuseMsg"), true, false)
    end
  else
    logerror("[ReconnectLogic - BHD断线重连] 准备重连确认弹窗 *** no SecondConfirmCancelReconnect")
    if ConsoleDlc then
      local bIsDownloaded = ConsoleDlc:IsDLCAvailable(ConsoleDlc.BHDDlcName)
      local bIsBHDMounted = ConsoleDlc:IsDLCMounted(ConsoleDlc.BHDDlcName)
      if bIsDownloaded and not bIsBHDMounted then
        loginfo("[ReconnectLogic - BHD断线重连] 重新挂载DLC *** ", ConsoleDlc.BHDDlcName)
        ConsoleDlc:MountDLC(ConsoleDlc.BHDDlcName)
      end
    end
    if IsPS5Family() then
      Timer.DelayCall(0.5, function()
        local tipView = Module.GCloudSDK:ShowCommonTip(Module.Reconnect.Config.Loc.ReconnectConfirmBHD, Module.Reconnect.Config.Loc.ConfirmReconnectTxt, Module.Reconnect.Config.Loc.CancelReconnectTxt, false, SafeCallBack(this.ConfirmReconnect, nil, true), SafeCallBack(this.CancelReconnect, nil, false, "RefuseMsg"), true, false)
        if Facade.ModuleManager:IsModuleValid("Reconnect") then
          Module.Reconnect.Field:SetReconnectBHDTipView(tipView)
        end
      end)
    else
      local tipView = Module.GCloudSDK:ShowCommonTip(Module.Reconnect.Config.Loc.ReconnectConfirmBHD, Module.Reconnect.Config.Loc.ConfirmReconnectTxt, Module.Reconnect.Config.Loc.CancelReconnectTxt, false, SafeCallBack(this.ConfirmReconnect, nil, true), SafeCallBack(this.CancelReconnect, nil, false, "RefuseMsg"), true, false)
      if Facade.ModuleManager:IsModuleValid("Reconnect") then
        Module.Reconnect.Field:SetReconnectBHDTipView(tipView)
      end
    end
  end
  DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Reconnect, EReconnectFlow.Start, EReportStatusCode.Success, 0, "")
end

-- Original source @ReconnectLogic.lua, lines 254-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:InvokeReconnectUrl]
ReconnectLogic.InvokeReconnectUrl = function(ip, port, mapId, token, ds_ip_list, is_observer, echo_ip_list)
  Server.MatchServer:SetIsReconnect(true)
  Server.MatchServer:ClearIpListInGame()
  Server.MatchServer.dsMapId = mapId
  Module.NetworkBusiness:SetEchoAddressByHostInfo(echo_ip_list)
  local vip, vport = Server.MatchServer:GetDsInfo(ds_ip_list, ip, port)
  local url = string.format("%s:%d?PlayerId=%s?Cookie=%s?MapId=%s?IsObserver=%s", tostring(vip), vport, Server.AccountServer:GetPlayerIdStr(), token, mapId, is_observer)
  logerror("[ReconnectLogic] url: " .. url)
  local Player = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if Player ~= nil then
    local matchModeInfo = Server.MatchServer:GetMatchModeInfo()
    local mapId, mapName, matchMode, gameRule
    if matchModeInfo then
      mapId = matchModeInfo.map_id
      mapName = Module.GameMode:GetMapInfo(mapId).MapName
      matchMode = matchModeInfo.game_mode
      gameRule = matchModeInfo.game_rule
      Facade.TableManager:GetDataTableManager():SetMatchModeId(matchModeInfo.match_mode_id)
    else
      logerror("[ReconnectLogic] no matchModeInfo")
    end
    log(matchMode == MatchGameMode.TDMGameMode, matchMode, "(true 重连Battle false 重连Game)")
    UGPGameplayStatics.LoadTODLevel(GetWorld())
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.ModeHall then
      if matchMode == MatchGameMode.TDMGameMode then
        Module.Reconnect.Config.flowEvtReconnectToBattle:Invoke(url, url, "Loading2Game")
        DataTableLoader.SetClientGameScene(EDataTableLoaderGameScene.GameScene_BattleField, GetWorld())
      elseif matchMode == MatchGameMode.BlackHawkDown then
        logerror("[ReconnectLogic - BHD断线重连] 准备重连 *** invoke evtReconnectToBHD", vip, vport, token)
        local bhdArgs = {
          PlayerID = Server.AccountServer:GetPlayerIdStr(),
          DSIp = vip,
          DSPort = vport,
          TokenId = token
        }
        Module.Reconnect.Config.evtReconnectToBHD:Invoke(bhdArgs)
        DataTableLoader.SetClientGameScene(EDataTableLoaderGameScene.GameScene_None, GetWorld())
      elseif gameRule == MatchGameRule.SOLChallengeRule then
        Module.Reconnect.Config.flowEvtReconnectToSOLChallenge:Invoke(url, url, "Loading2Game")
        DataTableLoader.SetClientGameScene(EDataTableLoaderGameScene.GameScene_SOL, GetWorld())
      else
        Module.Reconnect.Config.flowEvtReconnectToGame:Invoke(url, url, "Loading2Game")
        DataTableLoader.SetClientGameScene(EDataTableLoaderGameScene.GameScene_SOL, GetWorld())
      end
    elseif matchMode == MatchGameMode.BlackHawkDown then
      logerror("[ReconnectLogic - BHD断线重连] 准备重连 *** invoke evtReconnectToBHD", vip, vport, token)
      local bhdArgs = {
        PlayerID = Server.AccountServer:GetPlayerIdStr(),
        DSIp = vip,
        DSPort = vport,
        TokenId = token
      }
      Module.Reconnect.Config.evtReconnectToBHD:Invoke(bhdArgs)
      DataTableLoader.SetClientGameScene(EDataTableLoaderGameScene.GameScene_None, GetWorld())
    elseif gameRule == MatchGameRule.SOLChallengeRule then
      Module.Reconnect.Config.flowEvtReconnectToSOLChallenge:Invoke(url, url, "Loading2Game")
      DataTableLoader.SetClientGameScene(EDataTableLoaderGameScene.GameScene_SOL, GetWorld())
    else
      logerror("[ReconnectLogic] gameflow not modehall! invoke flowEvtReconnectToGame")
      Module.Reconnect.Config.flowEvtReconnectToGame:Invoke(url, url, "Loading2Game")
      DataTableLoader.SetClientGameScene(EDataTableLoaderGameScene.GameScene_SOL, GetWorld())
    end
    Facade.SoundManager:StopBGM()
  else
    logerror("[ReconnectLogic] player is nil")
  end
end

-- Original source @ReconnectLogic.lua, lines 337-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:CancelReconnect].<upvalue:fOnCancelReconnectMatchRes>.<upvalue:JoinTeamVoice>
ReconnectLogic.CancelReconnect = function()
  Server.TeamServer.Events.evtJoinTeam:Invoke(Server.TeamServer:GetTeamID())
  Server.TeamServer.Events.evtTeamInfosUpdated:RemoveListener(JoinTeamVoice)
end

-- Original source @ReconnectLogic.lua, lines 342-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:ConfirmReconnect]
ReconnectLogic.ConfirmReconnect = function()
  if IsPS5Family() and not Module.ConsolePackage:IsPlayGoFinished() then
    local matchModeInfo = Server.MatchServer:GetMatchModeInfo()
    local mapId = matchModeInfo.map_id
    local moduleName = LiteDownloadManager:GetModuleNameByMapId(mapId)
    local isDownload = Module.ExpansionPackCoordinator:IsDownloadedByMapID(mapId)
    if matchModeInfo.match_mode_id ~= Server.GuideServer.NewPlayerGuideMatchModeId and not isDownload then
      Module.Reconnect.Field:SetReconnectWindowHandle(nil)
      Timer.DelayCall(0.5, function()
        Module.GCloudSDK:ShowCommonTip(string.format(Module.Preparation.Config.Tips.MapNotReady), Module.CommonTips.Config.Loc.BtnConfirm, nil, true, SafeCallBack(this.OpenReconnectPanel, nil, true), nil, true, false)
      end)
      return
    end
  end
  UDFMIrisEnterSeamlessGameplayHelper.SetClientSeamlessTravelEnable(GetWorld(), false)
  DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Reconnect, EReconnectFlow.Decide, EReportStatusCode.Success, 1, "")

  local function fOnConfirmReconnectMatchSecondRes(res)
    if res.result ~= 0 then
      if res.result == Err.MatchRoomPlayerReconnectVersionError then
        Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.Reconnect.Config.Loc.VersionNotMatch, SafeCallBack(this.CancelReconnect, nil, false, "RefuseMsg"))
      end
      logerror("[ReconnectLogic] reconnect to game failed, result = ", res.result)
      LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
      Server.MatchServer.Events.evtMatchCannotReconnect:Invoke()
      return
    end
    logtable(res, true)
    local matchModeInfo = Server.MatchServer:GetMatchModeInfo()
    if matchModeInfo.game_mode == MatchGameMode.TDMGameMode then
      Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MPApply)
    end
    if matchModeInfo.game_mode == MatchGameMode.WorldGameMode then
      if Server.ArmedForceServer:CheckIsRentalStatus() then
        Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.MainRental)
      elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.SOLChallenge)
      else
        Server.ArmedForceServer:SetCurSlotGroupId(ESlotGroup.Player)
      end
    end
    local dsRoomId = res.ds_room_id
    local dsTeamId = res.ds_team_id
    local ip = res.ds_textual_ip
    local port = res.ds_port
    local token = res.ds_token
    local mapId = res.map_id
    local ds_ip_list = res.ds_ip_list
    local is_observer = res.is_observer
    local echo_ip_list = res.xunyou_ip_list
    local player_gvoice_info = res.player_gvoice_info
    if res.camp_id then
      Server.MatchServer:SetCampId(res.camp_id)
      Server.MatchServer.Events.evtMatchCampUpdate:Invoke(res.camp_id)
    end
    Server.MatchServer:SetDsRoomId(dsRoomId)
    Server.MatchServer:SetDsTeamId(dsTeamId)
    Server.MatchServer:SetDsTeamGVoiceInfo(player_gvoice_info)
    Server.MatchServer:GotoInGame()
    Server.MatchServer.Events.evtMatchReconnect:Invoke()
    Server.GameModeServer:SetMatchMode(matchModeInfo)
    if LiteDownloadManager then
      LiteDownloadManager:MountMapPakByMapId(mapId)
    end
    this.InvokeReconnectUrl(ip, port, mapId, token, ds_ip_list, is_observer, echo_ip_list)
    Server.MatchServer:CheckToRollbackTransition(true)
  end

  local function fOnConfirmReconnectMatchGetInfo()
    local bServerInGame = Server.AccountServer:IsPlayerInGame()
    local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    local bClientInGame = curGameFlow == EGameFlowStageType.Game
    logwarning("[ReconnectLogic] fOnConfirmReconnectMatchGetInfo, bClientInGame, PlayerState", tostring(bServerInGame), tostring(bClientInGame), Server.AccountServer:GetPlayerState())
    if bServerInGame and not bClientInGame then
      logerror("[ReconnectLogic] fOnConfirmReconnectMatchGetInfo request reconnect")
      Server.InventoryServer:FetchAllItems()
      Server.MatchServer:ReqReconnectMatch(true, fOnConfirmReconnectMatchSecondRes)
    elseif not bServerInGame then
      Server.MatchServer:EndMatching()
      logerror("[ReconnectLogic] fOnConfirmReconnectMatchGetInfo game finished")
      LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
      Module.CommonTips:ShowConfirmWindowWithSingleBtn(NSLOCTEXT("ReconnectModule", "Lua_Reconnect_GameFinished", "对局已结束"), function()
        logwarning("fOnConfirmReconnectMatchGetInfo 对局结束，取消重连")
      end, NSLOCTEXT("ReconnectModule", "Lua_Reconnect_GameFinishedComfirm", "确认"))
      Server.MatchServer.Events.evtEndMatching:Invoke()
    end
  end

  LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(true)
  Server.AccountServer:GetStateInfo(fOnConfirmReconnectMatchGetInfo)
  Module.Reconnect.Field:SetReconnectWindowHandle(nil)
  this.TryClearBHDTipView()
end

-- Original source @ReconnectLogic.lua, lines 462-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:CancelReconnect].<upvalue:fOnCancelReconnectMatchRes>
ReconnectLogic.CancelReconnect__L462_511 = function(res)
  logerror("[ReconnectLogic] fOnCancelReconnectMatchGetInfo")

  local function handleCancelReconnectMatchRes()
    local function fOnCancelReconnectMatchGetInfo()
      Server.MatchServer:EndMatching()
      
      if Server.AccountServer:IsInTeam() then
        if Server.TeamServer:IsInTeam() then
          JoinTeamVoice()
        else
          Server.TeamServer.Events.evtTeamInfosUpdated:AddListener(JoinTeamVoice)
        end
      end
    end
    
    Server.InventoryServer:FetchAllItems()
    Server.AccountServer:GetStateInfo(fOnCancelReconnectMatchGetInfo)
    Module.Reconnect.Config.Events.evtOnCancelReconnectMatchRes:Invoke()
    local curflow = Facade.GameFlowManager:GetCurrentGameFlow()
    if Facade.GameFlowManager:CheckMainFlowSOL(curflow, EMainFlowStageType.SOL) then
      logerror("[ReconnectLogic] CancelReconnect...game flow = SafeHouse")
      Server.MatchServer.Events.evtReEnterSafeHouse:Invoke()
    elseif Facade.GameFlowManager:CheckMainFlowSOL(curflow, EMainFlowStageType.SOLChallenge) then
      logerror("[ReconnectLogic] CancelReconnect...game flow = LobbySOLChallenge")
      Server.MatchServer.Events.evtReEnterSOLChallenge:Invoke()
    elseif curflow == EGameFlowStageType.Lobby then
      logerror("[ReconnectLogic] CancelReconnect...game flow = Lobby")
      Server.MatchServer.Events.evtReEnterBattleField:Invoke()
    elseif curflow == EGameFlowStageType.LobbyBHD then
      logerror("[ReconnectLogic - BHD断线重连] 取消重连 *** CancelReconnect...game flow = LobbyBHD")
    else
      logerror("[ReconnectLogic] CancelReconnect...game flow = ", curflow)
    end
  end

  if PLATFOMR_XSX == 1 or PLATFOMR_PS5 == 1 then
    if Server.RoleInfoServer:HasCrossPlayPrivilegeChanged() then
      Server.TeamServer:ExitTeam(handleCancelReconnectMatchRes)
    else
      handleCancelReconnectMatchRes()
    end
  else
    handleCancelReconnectMatchRes()
  end
  Server.MatchServer:CheckToRollbackTransition(true)
end

-- Original source @ReconnectLogic.lua, lines 514-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:SecondConfirmCancelReconnect]
ReconnectLogic.SecondConfirmCancelReconnect = function()
  logerror("[ReconnectLogic] secondConfirmCancelReconnect show")
  Timer.DelayCall(0.1, function()
    Module.GCloudSDK:ShowCommonTip(Module.Reconnect.Config.Loc.ReconnectSeconedConfirm, Module.Reconnect.Config.Loc.ConfirmTxt, Module.Reconnect.Config.Loc.CancelTxt, false, SafeCallBack(this.ConfirmReconnect, nil, true), SafeCallBack(this.CancelReconnect, nil, false, "RefuseMsg"), true, false)
  end)
end

-- Original source @ReconnectLogic.lua, lines 530-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:CancelReconnect]
ReconnectLogic.CancelReconnect__L530_566 = function()
  logerror("[ReconnectLogic] CancelReconnect...")
  DFMGlobalEvents.evtReportEvent:Invoke(EReportCategoryName.Reconnect, EReconnectFlow.Decide, EReportStatusCode.Success, 2, "")
  Module.Reconnect.Config.Events.evtOnCancelReconnectMatchBtnClicked:Invoke()
  Server.MatchServer:ReqReconnectMatch(false, fOnCancelReconnectMatchRes)
  LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false)
  Module.Reconnect.Field:SetReconnectWindowHandle(nil)
  if IsPS5Family() or IsXboxSeries() then
    local bShouldBackToLogin = false
    local UDFMGameLoadingManager = import("DFMGameLoadingManager")
    local DFMGameLoadingManager = UDFMGameLoadingManager.GetGameLoadingManager(GetGameInstance())
    if DFMGameLoadingManager then
      if Server.MatchServer:GetIsWaitForGotoGame() and (DFMGameLoadingManager:IsPendingLoadMP() or DFMGameLoadingManager:IsPendingLoadSOL()) then
        bShouldBackToLogin = true
      end
      if DFMGameLoadingManager:IsLoading() then
        DFMGameLoadingManager:SetCloseLoadingViewAfterLoading(true)
        DFMGameLoadingManager:ResetLoadingState()
        bShouldBackToLogin = true
      end
    end
    if bShouldBackToLogin then
      Facade.ProtoManager:CancelReconnect()
    end
  end
  this.TryClearBHDTipView()
  Server.MatchServer:EndMatching()
end

-- Original source @ReconnectLogic.lua, lines 568-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:TryClearBHDTipView]
ReconnectLogic.TryClearBHDTipView = function()
  local tipView = Module.Reconnect.Field:GetReconnectBHDTipView()
  if tipView and isvalid(tipView) then
    if tipView.RemoveSelf then
      tipView:RemoveSelf()
      logwarning("[BHD断线重连 - BHDGameController Step6] 流程触发取消 成功 *** tipView:RemoveSelf()")
    elseif tipView.RemoveFromParent then
      tipView:RemoveFromParent()
      logwarning("[BHD断线重连 - BHDGameController Step6] 流程触发取消 成功 *** tipView:RemoveFromParent()")
    else
      logerror("[BHD断线重连 - BHDGameController Step6] 流程触发取消 失败 *** tipView 无法调用RemoveSelf 和 RemoveFromParent方法")
    end
  else
    logwarning("[BHD断线重连 - BHDGameController Step6] 无需流程触发取消 *** tipView不存在")
  end
  if Facade.ModuleManager:IsModuleValid("Reconnect") then
    Module.Reconnect.Field:SetReconnectBHDTipView(nil)
  end
end

-- Original source @ReconnectLogic.lua, lines 592-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:StartDsCountTimer]
ReconnectLogic.StartDsCountTimer = function()
  local DelayStartIdcQuerySeconds = 2
  logformat("[LogDFMGameIdcSelector] will StartIDCSelector in %f seconds later", DelayStartIdcQuerySeconds)
  if Module.Reconnect.Field:GetDsInterfaceHandler() then
    ReconnectLogic.StopDsCountTimer()
  end
  Module.Reconnect.Field:SetDsInterfaceHandler(Timer:NewIns(DelayStartIdcQuerySeconds, 0))
  Module.Reconnect.Field:GetDsInterfaceHandler():AddListener(ReconnectLogic._GetIdcListImpl)
  Module.Reconnect.Field:GetDsInterfaceHandler():Start()
end

-- Original source @ReconnectLogic.lua, lines 603-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:_GetIdcListImpl]
ReconnectLogic.GetIdcListImpl = function()
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    log("[LogDFMGameIdcSelector] ReconnectLogic._GetIdcListImpl req cancel because it's ingame time")
    return
  elseif not Facade.ProtoManager:IsConnected() then
    log("[LogDFMGameIdcSelector] ReconnectLogic._GetIdcListImpl req cancel because network disconnect")
    return
  else
    log("[LogDFMGameIdcSelector] ReconnectLogic._GetIdcListImpl req")
  end

  local function f(res)
    local tickTime = res.client_conf and res.client_conf.client_ping_tick or 0
    local bEnableTick = res.client_conf and res.client_conf.client_ping_switch or false
    local newTickInterval = tickTime or 30
    logformat("[LogDFMGameIdcSelector] ReconnectLogic._GetIdcListImpl resp with getlistInterval: %ds, enabletick: %d", tickTime, bEnableTick and 1 or 0)
    if bEnableTick == false then
      log("[LogDFMGameIdcSelector] ReconnectLogic._GetIdcListImpl resp client_ping_switch", res.client_conf and res.client_conf.client_ping_switch or false)
      if Module.Reconnect.Field:GetDsInterfaceHandler() then
        ReconnectLogic.StopDsCountTimer()
      end
      return
    end
    log("[LogDFMGameIdcSelector] SetDsCountTimer Interval ", newTickInterval)
    if Module.Reconnect.Field:GetDsInterfaceHandler() then
      Module.Reconnect.Field:GetDsInterfaceHandler():SetIntervalValue(newTickInterval)
    end
  end

  Module.NetworkBusiness:GetIdcList(f)
end

-- Original source @ReconnectLogic.lua, lines 634-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:StopDsCountTimer]
ReconnectLogic.StopDsCountTimer__L634_642 = function()
  log("[LogDFMGameIdcSelector] ReconnectLogic.StopDsCountTimer")
  if Module.Reconnect.Field:GetDsInterfaceHandler() then
    Module.Reconnect.Field:GetDsInterfaceHandler():Stop()
    Module.Reconnect.Field:GetDsInterfaceHandler():RemoveListener(ReconnectLogic._GetIdcListImpl)
    Module.Reconnect.Field:GetDsInterfaceHandler():Release()
    Module.Reconnect.Field:SetDsInterfaceHandler(nil)
  end
end

-- Original source @ReconnectLogic.lua, lines 644-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:_IsResourceDownload]
ReconnectLogic.IsResourceDownload = function()
  local matchModeInfo = Server.MatchServer:GetMatchModeInfo()
  if matchModeInfo == nil then
    logerror("[ReconnectLogic] _IsResourceDownload matchModeInfo is nil")
    return true
  end
  local bMapResReady = true
  local mpaID = matchModeInfo.map_id
  local mapModuleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(mpaID)
  if mapModuleName ~= nil then
    if IsMobile() then
      if LiteDownloadManager:IsPufferInitSucceed() == true then
        LiteDownloadManager:MountMapPakByMapId(mpaID)
        if IsBuildRegionGlobal() or IsBuildRegionGA() then
          if Server.GameModeServer:IsMP() then
            local mpModuelName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
            local MPOnlyState = LiteDownloadManager:GetModuleStateByModuleName(mpModuelName)
            local moduleState = LiteDownloadManager:GetModuleStateByModuleName(mapModuleName)
            if MPOnlyState ~= 1 or moduleState ~= 1 then
              bMapResReady = false
            end
          elseif Server.GameModeServer:IsSOL(matchModeInfo) then
            local solModuelName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
            local SOLOnlyState = LiteDownloadManager:GetModuleStateByModuleName(solModuelName)
            local moduleState = LiteDownloadManager:GetModuleStateByModuleName(mapModuleName)
            if SOLOnlyState ~= 1 or moduleState ~= 1 then
              bMapResReady = false
            end
          end
        else
          local moduleState = LiteDownloadManager:GetModuleStateByModuleName(mapModuleName)
          if moduleState ~= 1 then
            bMapResReady = false
          end
        end
      end
    elseif PLATFORM_WINDOWS then
      bMapResReady = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(mapModuleName)
    end
    logerror("[ReconnectLogic] bMapResReady:" .. tostring(bMapResReady))
  end
  return bMapResReady
end

-- Original source @ReconnectLogic.lua, lines 688-699.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectLogic][string:_OpenNoResPanel]
ReconnectLogic.OpenNoResPanel = function()
  Module.GCloudSDK:ShowCommonTip(Module.Reconnect.Config.Loc.NoResTips, Module.Reconnect.Config.Loc.ConfirmText, nil, true, nil, nil, true, false)
end

return ReconnectLogic
