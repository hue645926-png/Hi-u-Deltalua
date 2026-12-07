-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic
-- Debug sources: @IrisSafeHouseGameFlowLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseGameFlowLogic = {}

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 45-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:EnterSafeHouse]
IrisSafeHouseGameFlowLogic.EnterSafeHouse = function()
  log("EnterSafeHouse")
  Module.IrisSafeHouse.Field.bEnteringSafeHouse = true
  Module.IrisSafeHouse.Field._bOpeningMainPanelByGameFlowChange = true
  IrisSafeHouseGameFlowLogic.AddEvents()
  Module.Hall:GetStateInfo(function()
    EnterIrisWorldLogic.OpenReconnectWindow()
  end)
  local world = GetWorld()
  if world then
    local worldSettings = world:K2_GetWorldSettings()
    if worldSettings then
      worldSettings.bEnableWorldBoundsChecks = false
    end
  end
  if Module.IrisSafeHouse.Field:GetPreloadSandBoxMap() >= 1 then
    Module.SandBoxMap:PreloadSandBoxMap()
  end
  UDFMTODSubSystem.Get():SetSequenceManagerRunningStatus(false)
  if DFHD_LUA == 1 then
    HDIrisSafeHouseMatchLogic.Init()
  end
  if IsHD() and bNewMainFlow and IrisSafeHouseGameFlowLogic.CheckShouldEnter3DSafeHouse() then
    log("Enter MS24 PC new mainflow.")
    Module.CommonBar:ShowBottomBar(function()
    end)
    Module.CommonBar:ShowTopBar(function()
      Module.IrisSafeHouse:InitMainTab()
      Module.IrisSafeHouse.Config.evtTopBarFinished:Invoke()
      Module.IrisSafeHouse:Enter3DSafeHouse()
    end)
    return
  end
  if IsHD() then
    Module.CommonBar:ShowBottomBar(function()
    end)
    Module.CommonBar:ShowTopBar(function()
      Module.IrisSafeHouse:InitMainTab()
      Module.IrisSafeHouse:OpenMainTabView(1)
      Module.IrisSafeHouse.Config.evtTopBarFinished:Invoke()
    end)
  else
    Module.CommonBar:ShowTopBar(function()
      logerror("IrisSafeHouseGameFlowLogic.EnterSafeHouse, show IrisWorldEntryMainPanel")
      Facade.UIManager:AsyncShowUI(UIName2ID.IrisWorldEntryMainPanel)
    end)
  end
  Facade.UIManager:SetStackBottomKeepMode(true, "IrisSafeHouseGameFlowLogic")
  Module.IrisSafeHouse.Field.bEnteringSafeHouse = false
  Module.IrisSafeHouse.Config.evtFinishEnterSafeHouse:Invoke(false)
  Module.CollectionRoom:StopProcedure(EProcedureType.EnterCollectionRoom)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 146-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:ExitSafeHouse]
IrisSafeHouseGameFlowLogic.ExitSafeHouse = function()
  log("ExitSafeHouse")
  Module.IrisSafeHouse:UninitMainTab()
  IrisSafeHouseGameFlowLogic.RemoveEvents()
  Module.LobbyDisplay:SetSwitchMainFlowEnd(false)
  Server.MatchServer:ResetSafeHouseDSInfo()
  if DFHD_LUA == 1 then
    HDIrisSafeHouseMatchLogic.Uninit()
  end
  local world = GetWorld()
  if world then
    local worldSettings = world:K2_GetWorldSettings()
    if worldSettings then
      worldSettings.bEnableWorldBoundsChecks = true
    end
  end
  LightUtil.SetMiniWorld(false)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localCtrl and localCtrl.ChangeTouchControlMode then
    localCtrl:ChangeTouchControlMode(true)
  end
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 187-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:AddEvents]
IrisSafeHouseGameFlowLogic.AddEvents = function()
  IrisSafeHouseEquipLogic.AddListener()
  IrisSafeHouseBuildingLogic.AddListener()
  IrisSafeHouseSubStageLogic.AddUIChangeListener()
  Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:AddListener(IrisSafeHouseSubStageLogic.OnPakDownloadResult)
  UDFMGameplayDelegates.Get(GetWorld()).OnTODActorBeginPlay:Add(IrisSafeHouseGameFlowLogic.OnTODActorBeginPlay)
  PerfGearPipeline.Get().OnQualityApplied:Add(IrisSafeHouseGameFlowLogic.OnQualityApplied)
  UDFMGameplayDelegates.Get(GetWorld()).OnSOLIntroEventCutScenePlay:Add(IrisSafeHouseGameFlowLogic._OnSOLIntroEventCutScenePlay)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnIrisEnterStageChange:Add(IrisSafeHouseGameFlowLogic._OnIrisEnterStageChange)
  Server.MatchServer:AddSeamlessMapSignChangeEvent()
  Server.MatchServer.Events.evtMatchStateChanged:AddListener(IrisSafeHouseSubStageLogic.OnMatchStateChanged)
  Module.IrisSafeHouse.Config.evtFinishEnterSafeHouse:AddListener(IrisSafeHouseGameFlowLogic.OnFinishEnterSafeHouse)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 206-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:RemoveEvents]
IrisSafeHouseGameFlowLogic.RemoveEvents = function()
  IrisSafeHouseEquipLogic.RemoveListener()
  IrisSafeHouseBuildingLogic.RemoveListener()
  IrisSafeHouseSubStageLogic.RemoveUIChangeListener()
  Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:RemoveListener(IrisSafeHouseSubStageLogic.OnPakDownloadResult)
  UDFMGameplayDelegates.Get(GetWorld()).OnTODActorBeginPlay:Remove(IrisSafeHouseGameFlowLogic.OnTODActorBeginPlay)
  PerfGearPipeline.Get().OnQualityApplied:Remove(IrisSafeHouseGameFlowLogic.OnQualityApplied)
  UDFMGameplayDelegates.Get(GetWorld()).OnSOLIntroEventCutScenePlay:Remove(IrisSafeHouseGameFlowLogic._OnSOLIntroEventCutScenePlay)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnIrisEnterStageChange:Remove(IrisSafeHouseGameFlowLogic._OnIrisEnterStageChange)
  Server.MatchServer.Events.evtMatchStateChanged:RemoveListener(IrisSafeHouseSubStageLogic.OnMatchStateChanged)
  Module.IrisSafeHouse.Config.evtFinishEnterSafeHouse:RemoveListener(IrisSafeHouseGameFlowLogic.OnFinishEnterSafeHouse)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 225-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:OnFinishEnterSafeHouse]
IrisSafeHouseGameFlowLogic.OnFinishEnterSafeHouse = function(bIs3DSafeHouse)
  loginfo("IrisSafeHouseGameFlowLogic.OnFinishEnterSafeHouse")
  logwarning("OnFinishEnterSafeHouse - Popup phase 1 ChecktoShowSeasonRestartWindowWithPromise")
  Module.Ranking:ChecktoShowSeasonRestartWindowWithPromise():Then(function()
    logwarning("OnFinishEnterSafeHouse - Popup phase 2 CheckAndShowFacePopWithPromise")
    return Module.FacePop:CheckAndShowFacePopWithPromise()
  end):Then(function()
    logwarning("OnFinishEnterSafeHouse - Popup phase 3 Settlement")
    return Module.Settlement:TryOpenSettlementUIWithPromise("sol")
  end):Then(function(isRealSettlement)
    logwarning("OnFinishEnterSafeHouse - Popup phase 4 PlayerReturn, isRealSettlement = ", isRealSettlement)
    return Module.PlayerReturn:DoPopupSequence(isRealSettlement, false, not bIs3DSafeHouse)
  end):Then(function(isRealSettlement)
    logwarning("OnFinishEnterSafeHouse - Popup phase 5 Safe ")
    return Module.Safe:CheckNtfs()
  end):Then(function()
    logwarning("OnFinishEnterSafeHouse - Popup phase 6 Tutorial reward tip")
    Module.PlayerReturn:ShowPendingRewardTip()
  end):Then(function()
    logwarning("OnFinishEnterSafeHouse - Popup phase 7 OnlineDurationAlertWindow")
    return Module.GCloudSDK:CheckShowOnlineDurationAlertWindow()
  end)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 300-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:Exit2DSafeHouse]
IrisSafeHouseGameFlowLogic.Exit2DSafeHouse = function()
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 315-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:EnterBattlefield]
IrisSafeHouseGameFlowLogic.EnterBattlefield = function()
  Module.IrisSafeHouse.Config.flowEvtToEnterLobby:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_BattlefieldHall)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 319-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:EnterSafeHouseFlow]
IrisSafeHouseGameFlowLogic.EnterSafeHouseFlow = function(bForceEnter2DLobby)
  log("EnterSafeHouseFlow", bForceEnter2DLobby)
  if bForceEnter2DLobby == true then
    IrisSafeHouseGameFlowLogic.SetForceEnter3DSafeHouse(false)
  end
  Module.IrisSafeHouse.Config.flowEvtToEnterSafeHouse:Invoke("", "", "TransitionLobby", EGPLoadingDestination.EGPLD_SOLHall)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 327-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:SetForceEnter3DSafeHouse]
IrisSafeHouseGameFlowLogic.SetForceEnter3DSafeHouse = function(bForceEnter3DSafeHouseNextTime)
  IrisSafeHouseGameFlowLogic.bForceEnter3DSafeHouseNextTime = bForceEnter3DSafeHouseNextTime
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 331-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:CheckShouldEnter3DSafeHouse]
IrisSafeHouseGameFlowLogic.CheckShouldEnter3DSafeHouse = function()
  local bForceEnter3DSafeHouseNextTime = IrisSafeHouseGameFlowLogic.bForceEnter3DSafeHouseNextTime
  if bForceEnter3DSafeHouseNextTime ~= nil then
    IrisSafeHouseGameFlowLogic.bForceEnter3DSafeHouseNextTime = nil
    return bForceEnter3DSafeHouseNextTime
  end
  return IrisSafeHouseGameFlowLogic.bShouldEnter3DSafeHouse
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 341-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:EnterBHDHallFlow]
IrisSafeHouseGameFlowLogic.EnterBHDHallFlow = function()
  local bIsBlackHawkUnlocked
  local lockResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemBHD, nil, nil, false)
  if lockResult == EFirstLockResult.Disappear or lockResult == EFirstLockResult.Close_Lock then
    bIsBlackHawkUnlocked = false
  else
    bIsBlackHawkUnlocked = true
  end
  if bIsBlackHawkUnlocked then
    Module.IrisSafeHouse.Config.flowEvtToEnterLobbyBHD:Invoke("", GGameLevelUrl.LobbyBHD, "Loading2BHD", EGPLoadingDestination.EGPLD_MainHall)
  elseif DFHD_LUA == 1 then
    Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.PleaseWait, 3)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.PleaseWaitMobile, 3)
  end
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 360-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:ReEnterSafeHouseFlow]
IrisSafeHouseGameFlowLogic.ReEnterSafeHouseFlow = function()
  Module.IrisSafeHouse.Config.flowEvtToReEnterSafeHouse:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 364-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:ReEnterBattleFieldFlow]
IrisSafeHouseGameFlowLogic.ReEnterBattleFieldFlow = function()
  Module.IrisSafeHouse.Config.flowEvtToReEnterBattleField:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 368-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:SeamlessFailReturn2SafeHouse]
IrisSafeHouseGameFlowLogic.SeamlessFailReturn2SafeHouse = function()
  IrisSafeHouseSubStageLogic.TeleportTo3DSafeHouseOutsideLoc()
  Module.IrisSafeHouse:OpenMainTabView(1)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 405-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:EnterModeHallFlowProcess]
IrisSafeHouseGameFlowLogic.EnterModeHallFlowProcess = function()
  logwarning("IrisSafeHouseGameFlowLogic.EnterModeHallFlowProcess")

  local function fOnExit()
    Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
    Server.GameModeServer:SetMatchModes({})
    Module.IrisSafeHouse:RedirectEnterToModeHallFlow()
  end

  if Server.TeamServer:GetTeamNum() > 1 then
    Module.CommonTips:ShowConfirmWindow(Module.IrisSafeHouse.Config.Loc.ConfirmExit, fOnExit, nil, Module.IrisSafeHouse.Config.Loc.Cancel, Module.IrisSafeHouse.Config.Loc.Confirm)
  elseif Server.MatchServer:GetIsMatching() then
    Module.CommonTips:ShowConfirmWindow(Module.IrisSafeHouse.Config.Loc.BreakMatchingWarn, fOnExit, nil, Module.IrisSafeHouse.Config.Loc.Cancel, Module.IrisSafeHouse.Config.Loc.Confirm)
  else
    fOnExit()
  end
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 432-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:RedirectToModeHallProcess]
IrisSafeHouseGameFlowLogic.RedirectToModeHallProcess = function()
  local function fExitTeamCallback()
    Module.ArmedForce:ClearOutfitFlowFlag()
    
    Facade.UIManager:CloseAllPopUI()
    Facade.UIManager:PopAllUI(true, false, MapPopAllUIReason2Str.BackActionToModeHall)
    Module.IrisSafeHouse.Config.flowEvtBackToModeHall:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
  end

  local function fTryClear()
    if Server.TeamServer:IsInTeam() then
      Server.TeamServer:ExitTeam(fExitTeamCallback)
    elseif Server.MatchServer:GetIsMatching() then
      Server.TeamServer:SendCancelMatching(fExitTeamCallback)
    else
      fExitTeamCallback()
    end
  end

  trycall(fTryClear)
end

-- Original source @IrisSafeHouseGameFlowLogic.lua, lines 451-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHouseGameFlowLogic][string:EnterModeHallDontForceExitTeamFlowProcess]
IrisSafeHouseGameFlowLogic.EnterModeHallDontForceExitTeamFlowProcess = function()
  logwarning("IrisSafeHouseGameFlowLogic.EnterModeHallDontForceExitTeamFlowProcess")
  if Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 and Server.TeamServer:IsReady() and not Server.TeamServer:IsCaptial() then
    Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.CantBacktoModeHallInReady)
    return
  elseif Server.MatchServer:GetIsMatching() then
    Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.CantBacktoModeHallInMatching)
    return
  end

  local function fOnExit()
    Module.IrisSafeHouse:RedirectEnterToModeHallFlow()
    if Server.TeamServer:IsInTeam() then
      Server.TeamServer:ExitTeam()
      Server.GameModeServer:SetMatchMode(Server.GameModeServer:GetUnknownGameMode())
      Server.GameModeServer:SetMatchModes({})
    end
  end

  if Server.TeamServer:IsInTeam() then
    if 1 < Server.TeamServer:GetTeamNum() then
      Module.CommonTips:ShowConfirmWindow(Module.IrisSafeHouse.Config.Loc.ConfirmExit, fOnExit, nil, Module.IrisSafeHouse.Config.Loc.Cancel, Module.IrisSafeHouse.Config.Loc.Confirm)
    elseif Server.MatchServer:GetIsMatching() then
      Module.CommonTips:ShowConfirmWindow(Module.IrisSafeHouse.Config.Loc.BreakMatchingWarn, fOnExit, nil, Module.IrisSafeHouse.Config.Loc.Cancel, Module.IrisSafeHouse.Config.Loc.Confirm)
    else
      fOnExit()
    end
  else
    fOnExit()
  end
end

return IrisSafeHouseGameFlowLogic
