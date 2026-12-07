-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS
-- Debug sources: @DirectLoginLogic_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DirectLoginLogic_OS = {}

-- Original source @DirectLoginLogic_OS.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:EnsureOverseaHallUITableForFlow].<upvalue:log>
DirectLoginLogic_OS.EnsureOverseaHallUITableForFlow = function(...)
  loginfo("[DirectLoginLogic]", ...)
end

-- Original source @DirectLoginLogic_OS.lua, lines 101-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_DbgFlowName>
DirectLoginLogic_OS.ResolveAndEnter = function(flow)
  if flow == EGameFlowStageType.ModeHall then
    return "ModeHall"
  elseif flow == EGameFlowStageType.Lobby then
    return "Lobby"
  elseif flow == EGameFlowStageType.SafeHouse then
    return "SafeHouse"
  elseif flow == EGameFlowStageType.Login then
    return "Login"
  elseif flow == EGameFlowStageType.LoginToModeHall then
    return "LoginToModeHall"
  elseif flow == EGameFlowStageType.ModeHallToLobby then
    return "ModeHallToLobby"
  elseif flow == EGameFlowStageType.ModeHallToSafeHouse then
    return "ModeHallToSafeHouse"
  end
  return tostring(flow)
end

-- Original source @DirectLoginLogic_OS.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_DbgSnapshot>.<upvalue:_DbgMaskHeld>
DirectLoginLogic_OS.ResolveAndEnter__L113_118 = function()
  if not (Facade and Facade.UIManager) or not Facade.UIManager.GetIsJumpRollbackTransition then
    return "nil"
  end
  return tostring(Facade.UIManager:GetIsJumpRollbackTransition())
end

-- Original source @DirectLoginLogic_OS.lua, lines 120-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_DbgSnapshot>
DirectLoginLogic_OS.ResolveAndEnter__L120_133 = function(tag)
  local flow = Facade.GameFlowManager and Facade.GameFlowManager:GetCurrentGameFlow() or "nil"
  local modeFetched = Server.ModeHallServer and Server.ModeHallServer.IsModeDataFetched and Server.ModeHallServer:IsModeDataFetched() or false
  logerror(_LOGIN_V2_DBG, tag, "HD=", tostring(IsHD()), "flow=", _DbgFlowName(flow), "(", tostring(flow), ")", "flowId=", DirectLoginLogic.GetFlowID(), "isV2=", tostring(DirectLoginLogic.IsV2()), "autoOnce=", tostring(_autoEnteredOnce), "jumpRollback=", _DbgMaskHeld(), "modeFetched=", tostring(modeFetched), "irisReady=", tostring(Module.IrisSafeHouse ~= nil))
end

-- Original source @DirectLoginLogic_OS.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetDebugInfo].<upvalue:_IsServerReady>
DirectLoginLogic_OS.GetDebugInfo = function(serverName)
  return Server ~= nil and rawget(Server, serverName) ~= nil
end

-- Original source @DirectLoginLogic_OS.lua, lines 148-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugSetModeForceUnavailable].<upvalue:_EnsureForceUnavailableLoaded>
DirectLoginLogic_OS.DebugSetModeForceUnavailable = function()
  if _forceUnavailableLoaded then
    return
  end
  if not Facade or not Facade.ConfigManager then
    return
  end
  _forceUnavailableLoaded = true
  local s = Facade.ConfigManager:GetUserString(KEY_FORCE_UNAVAILABLE, "")
  if s == "" then
    return
  end
  for tok in string.gmatch(s, "[^,]+") do
    local m = tonumber(tok)
    if m and 0 < m then
      _debugForcedUnavailable[m] = true
    end
  end
end

-- Original source @DirectLoginLogic_OS.lua, lines 162-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugClearAllForceUnavailable].<upvalue:_SaveForceUnavailable>
DirectLoginLogic_OS.DebugClearAllForceUnavailable = function()
  if not Facade or not Facade.ConfigManager then
    return
  end
  local list = {}
  for mode in pairs(_debugForcedUnavailable) do
    table.insert(list, tostring(mode))
  end
  table.sort(list)
  Facade.ConfigManager:SetUserString(KEY_FORCE_UNAVAILABLE, table.concat(list, ","))
end

-- Original source @DirectLoginLogic_OS.lua, lines 177-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:IsFeatureEnabled]
DirectLoginLogic_OS.IsFeatureEnabled = function()
  if IsBuildRegionCN() then
    return false
  end
  if not Facade or not Facade.ConfigManager then
    return false
  end
  if Facade.ConfigManager:GetBoolean(KEY_KILL_SWITCH, false) then
    return false
  end
  return true
end

-- Original source @DirectLoginLogic_OS.lua, lines 187-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetEffectiveV2ExpTagId].<upvalue:_GetExpTagIdOverride>
DirectLoginLogic_OS.GetEffectiveV2ExpTagId = function()
  if not Facade or not Facade.ConfigManager then
    return nil
  end
  local val = Facade.ConfigManager:GetUserInt(KEY_EXP_TAG_OVERRIDE, 0)
  if val and 0 < val then
    return val
  end
  return nil
end

-- Original source @DirectLoginLogic_OS.lua, lines 196-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetEffectiveV2ExpTagId]
DirectLoginLogic_OS.GetEffectiveV2ExpTagId__L196_198 = function()
  return _GetExpTagIdOverride() or MA3_V2_EXP_TAG_ID
end

-- Original source @DirectLoginLogic_OS.lua, lines 204-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetFlowID]
DirectLoginLogic_OS.GetFlowID = function()
  if not DirectLoginLogic.IsFeatureEnabled() then
    return DEFAULT_FLOW
  end
  if Facade.ConfigManager:GetBoolean(KEY_FORCE_V2, false) then
    return FLOW_LOGIN_V2
  end
  local expTagId = DirectLoginLogic.GetEffectiveV2ExpTagId()
  if 0 < expTagId and _IsServerReady("AccountServer") and Server.AccountServer:CheckExpTagIdValid(expTagId) then
    return FLOW_LOGIN_V2
  end
  return FLOW_LOGIN_V1
end

-- Original source @DirectLoginLogic_OS.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:IsV2]
DirectLoginLogic_OS.IsV2 = function()
  return DirectLoginLogic.GetFlowID() == FLOW_LOGIN_V2
end

-- Original source @DirectLoginLogic_OS.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ShouldUseOverseaHallUI]
DirectLoginLogic_OS.ShouldUseOverseaHallUI = function()
  return DirectLoginLogic.IsV2()
end

-- Original source @DirectLoginLogic_OS.lua, lines 236-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:EnsureOverseaHallUITableForFlow]
DirectLoginLogic_OS.EnsureOverseaHallUITableForFlow__L236_262 = function()
  if not REGION_OVERSEAS then
    return
  end
  if _hallUITableResolved then
    return
  end
  _hallUITableResolved = true
  local hallUITable = require("DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS")
  local wantOS = DirectLoginLogic.IsV2()
  if wantOS then
    hallUITable.Apply()
  else
    hallUITable.RevertToTrunk()
    hallUITable.ApplyMatchCardOnly()
  end
  local cfg = Module.IrisSafeHouse and Module.IrisSafeHouse.Config
  if cfg then
    cfg.bUseOverseaHallUI = hallUITable.IsApplied()
  end
  log("EnsureOverseaHallUITableForFlow wantOS=", wantOS, "applied=", hallUITable.IsApplied())
end

-- Original source @DirectLoginLogic_OS.lua, lines 264-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ResetHallUITableSession]
DirectLoginLogic_OS.ResetHallUITableSession = function()
  _hallUITableResolved = false
end

-- Original source @DirectLoginLogic_OS.lua, lines 285-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ResolveTargetMode].<upvalue:_GetServerLastMode>
DirectLoginLogic_OS.ResolveTargetMode = function()
  if not _IsServerReady("ModeHallServer") or not Server.ModeHallServer.GetServerLastMode then
    return nil
  end
  return Server.ModeHallServer:GetServerLastMode()
end

-- Original source @DirectLoginLogic_OS.lua, lines 293-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetDebugInfo].<upvalue:_GetLocalLastMode>
DirectLoginLogic_OS.GetDebugInfo__L293_301 = function()
  local val = Facade.ConfigManager:GetUserInt(KEY_LAST_MODE, 0)
  if val == MatchGameMode.TDMGameMode or val == MatchGameMode.WorldGameMode or val == MatchGameMode.BlackHawkDown then
    return val
  end
  return nil
end

-- Original source @DirectLoginLogic_OS.lua, lines 304-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ResolveTargetMode].<upvalue:_GetRegionRecommendedMode>
DirectLoginLogic_OS.ResolveTargetMode__L304_315 = function()
  if not Facade.ModuleManager:IsModuleValid("LitePackage") then
    return MatchGameMode.WorldGameMode
  end
  local recom = Module.LitePackage:GetModeRecommendation()
  if recom == "MP" then
    return MatchGameMode.TDMGameMode
  elseif recom == "SOL" then
    return MatchGameMode.WorldGameMode
  end
  return MatchGameMode.WorldGameMode
end

-- Original source @DirectLoginLogic_OS.lua, lines 319-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetDebugInfo].<upvalue:_IsModeUnlocked>
DirectLoginLogic_OS.GetDebugInfo__L319_331 = function(mode)
  if not Facade.ModuleManager:IsModuleValid("GameMode") then
    return false
  end
  if mode == MatchGameMode.TDMGameMode then
    return Module.GameMode.Field:IsModeUnlocked(EArmedForceMode.MP)
  elseif mode == MatchGameMode.WorldGameMode then
    return Module.GameMode.Field:IsModeUnlocked(EArmedForceMode.SOL)
  elseif mode == MatchGameMode.BlackHawkDown then
    return DFHD_LUA == 1 and Module.GameMode.Field:IsModeUnlocked(EArmedForceMode.BHD)
  end
  return false
end

-- Original source @DirectLoginLogic_OS.lua, lines 339-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetDebugInfo].<upvalue:_IsModeResourceDownloaded>
DirectLoginLogic_OS.GetDebugInfo__L339_352 = function(mode)
  if mode == MatchGameMode.BlackHawkDown then
    return true
  end
  local moduleName
  if mode == MatchGameMode.TDMGameMode then
    moduleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
  elseif mode == MatchGameMode.WorldGameMode then
    moduleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  else
    return false
  end
  return LiteDownloadManager:IsDownloadedByModuleName(moduleName)
end

-- Original source @DirectLoginLogic_OS.lua, lines 356-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:IsModePlayable].<upvalue:_IsModeAvailable>
DirectLoginLogic_OS.IsModePlayable = function(mode)
  _EnsureForceUnavailableLoaded()
  if _debugForcedUnavailable[mode] then
    return false
  end
  return _IsModeUnlocked(mode) and _IsModeResourceDownloaded(mode)
end

-- Original source @DirectLoginLogic_OS.lua, lines 367-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:IsModePlayable]
DirectLoginLogic_OS.IsModePlayable__L367_369 = function(mode)
  return _IsModeAvailable(mode)
end

-- Original source @DirectLoginLogic_OS.lua, lines 373-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ResolveTargetMode].<upvalue:_BuildAvailableMainModes>
DirectLoginLogic_OS.ResolveTargetMode__L373_378 = function()
  local list = {}
  if _IsModeAvailable(MatchGameMode.TDMGameMode) then
    table.insert(list, MatchGameMode.TDMGameMode)
  end
  if _IsModeAvailable(MatchGameMode.WorldGameMode) then
    table.insert(list, MatchGameMode.WorldGameMode)
  end
  return list
end

-- Original source @DirectLoginLogic_OS.lua, lines 383-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ResolveTargetMode]
DirectLoginLogic_OS.ResolveTargetMode__L383_431 = function()
  local available = _BuildAvailableMainModes()
  if #available == 0 then
    return _GetRegionRecommendedMode() or MatchGameMode.WorldGameMode, "fallback_no_resource"
  end
  if #available == 1 then
    return available[1], "single_resource"
  end
  local serverLast = _GetServerLastMode()
  if serverLast and _IsModeAvailable(serverLast) then
    return serverLast, "server"
  end
  if IsMobile() then
    local pick = Facade.ConfigManager:GetString("DOWNLOAD_BEFORELOGIN_GAME_MODE", "")
    if pick ~= "" then
      local pickMode
      if pick == "MP" then
        pickMode = MatchGameMode.TDMGameMode
      elseif pick == "SOL" then
        pickMode = MatchGameMode.WorldGameMode
      end
      if pickMode and _IsModeAvailable(pickMode) then
        return pickMode, "mobile_prelogin_pick"
      end
    end
  end
  local recom = _GetRegionRecommendedMode()
  if recom and _IsModeAvailable(recom) then
    return recom, "region"
  end
  return available[1], "fallback_first_available"
end

-- Original source @DirectLoginLogic_OS.lua, lines 447-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:TryAutoEnterMode].<upvalue:_ClaimV2TransitionMask>
DirectLoginLogic_OS.TryAutoEnterMode = function()
  if not Facade or not Facade.UIManager then
    logerror(_LOGIN_V2_DBG, "ClaimV2TransitionMask SKIP UIManager nil")
    return
  end
  Facade.UIManager:CommitTransition(true)
  Facade.UIManager:SetIsJumpRollbackTransition(true)
  log("ClaimV2TransitionMask")
  _DbgSnapshot("ClaimV2TransitionMask")
  local deferOk, defer = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS")
  if deferOk and defer and defer.ResetSession then
    defer.ResetSession()
  end
end

-- Original source @DirectLoginLogic_OS.lua, lines 462-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_ReleaseV2TransitionMaskIfHeld>
DirectLoginLogic_OS.ResolveAndEnter__L462_475 = function()
  if not Facade or not Facade.UIManager then
    logerror(_LOGIN_V2_DBG, "ReleaseV2TransitionMaskIfHeld SKIP UIManager nil")
    return
  end
  if Facade.UIManager:GetIsJumpRollbackTransition() then
    Facade.UIManager:CommitTransition(false)
    Facade.UIManager:SetIsJumpRollbackTransition(false)
    log("ReleaseV2TransitionMaskIfHeld")
    _DbgSnapshot("ReleaseV2TransitionMaskIfHeld")
  else
    logerror(_LOGIN_V2_DBG, "ReleaseV2TransitionMaskIfHeld SKIP mask not held")
  end
end

-- Original source @DirectLoginLogic_OS.lua, lines 477-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_WaitLoadingIdleThenEnter>.<upvalue:_FallbackToModeHallUI>.<upvalue:_CancelEnterWatchdog>
DirectLoginLogic_OS.ResolveAndEnter__L477_479 = function()
  _enterWatchdogGen = _enterWatchdogGen + 1
end

-- Original source @DirectLoginLogic_OS.lua, lines 481-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_WaitLoadingIdleThenEnter>.<upvalue:_AbortWaitLoadingEnter>
DirectLoginLogic_OS.ResolveAndEnter__L481_483 = function()
  _waitLoadingEnterGen = _waitLoadingEnterGen + 1
end

-- Original source @DirectLoginLogic_OS.lua, lines 485-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_WaitLoadingIdleThenEnter>.<upvalue:_FallbackToModeHallUI>
DirectLoginLogic_OS.ResolveAndEnter__L485_517 = function(tag, mode)
  logerror(_LOGIN_V2_DBG, "FallbackToModeHallUI tag=", tag or "nil")
  _AbortWaitLoadingEnter()
  _CancelEnterWatchdog()
  local curFlow = Facade.GameFlowManager and Facade.GameFlowManager:GetCurrentGameFlow() or 0
  if curFlow ~= EGameFlowStageType.ModeHall then
    logerror(_LOGIN_V2_DBG, "FallbackToModeHallUI already in lobby flow=", _DbgFlowName(curFlow), "-> release mask, stay in lobby")
    _ReleaseV2TransitionMaskIfHeld()
    Tracker.RecordFlowDecision("v2_fallback_stay_lobby", tag or "")
    return
  end
  local okRep, errRep = pcall(DirectLoginLogic.ReportFallbackMissingRes, tag, mode)
  if not okRep then
    logerror(_LOGIN_V2_DBG, "ReportFallbackMissingRes failed:", tostring(errRep))
  end
  _ReleaseV2TransitionMaskIfHeld()
  Tracker.RecordFlowDecision("v2_fallback_modehall_ui", tag or "")
  if Module.IrisSafeHouse and Module.IrisSafeHouse.ShowModeHallView then
    Module.IrisSafeHouse:ShowModeHallView()
  end
end

-- Original source @DirectLoginLogic_OS.lua, lines 519-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_WaitLoadingIdleThenEnter>.<upvalue:_DoEnterModeWithWatchdog>.<upvalue:_StartEnterStuckWatchdog>
DirectLoginLogic_OS.ResolveAndEnter__L519_566 = function(mode)
  _CancelEnterWatchdog()
  local gen = _enterWatchdogGen
  _enterWatchdogRetries = 0

  local function tick()
    if gen ~= _enterWatchdogGen then
      return
    end
    if not _autoEnteredOnce then
      return
    end
    local flow = Facade.GameFlowManager and Facade.GameFlowManager:GetCurrentGameFlow() or 0
    local maskHeld = Facade.UIManager and Facade.UIManager.GetIsJumpRollbackTransition and Facade.UIManager:GetIsJumpRollbackTransition() or false
    local stuckModeHall = flow == EGameFlowStageType.ModeHall
    if not stuckModeHall and not maskHeld then
      logerror(_LOGIN_V2_DBG, "watchdog clear: entered lobby ok mode=", mode, "flow=", flow, "retry=", _enterWatchdogRetries)
      return
    end
    if _enterWatchdogRetries < ENTER_STUCK_WATCHDOG_MAX_RETRIES then
      _enterWatchdogRetries = _enterWatchdogRetries + 1
      local loading = DFMGameLoadingManager and DFMGameLoadingManager.IsLoading and DFMGameLoadingManager:IsLoading()
      logerror(_LOGIN_V2_DBG, "watchdog pending flow=", flow, "mask=", maskHeld, "loading=", tostring(loading), "retry=", _enterWatchdogRetries, "/", ENTER_STUCK_WATCHDOG_MAX_RETRIES)
      Timer.DelayCall(ENTER_STUCK_WATCHDOG_SEC, tick)
      return
    end
    if stuckModeHall then
      logerror(_LOGIN_V2_DBG, "watchdog stuck ModeHall mode=", mode, "mask=", maskHeld, "-> fallback UI")
      _FallbackToModeHallUI("watchdog_stuck_modehall", mode)
    else
      logerror(_LOGIN_V2_DBG, "watchdog stuck flow=", flow, "mode=", mode, "mask held -> fallback UI")
      _FallbackToModeHallUI("watchdog_stuck_mask_held", mode)
    end
  end

  Timer.DelayCall(ENTER_STUCK_WATCHDOG_SEC, tick)
end

-- Original source @DirectLoginLogic_OS.lua, lines 581-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_WaitLoadingIdleThenEnter>.<upvalue:_DoEnterModeWithWatchdog>.<upvalue:_EnterMode>.<upvalue:_ApplyLobbyContextForMode>
DirectLoginLogic_OS.ResolveAndEnter__L581_591 = function(mode)
  local ok, logic = pcall(require, "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS")
  if ok and logic and logic.ApplyLobbyContextForMode then
    logic.ApplyLobbyContextForMode(mode)
    logerror(_LOGIN_V2_DBG, "ApplyLobbyContextForMode applied mode=", tostring(mode))
  else
    logerror(_LOGIN_V2_DBG, "ApplyLobbyContextForMode unavailable, ok=", tostring(ok), "err=", tostring(logic))
  end
end

-- Original source @DirectLoginLogic_OS.lua, lines 593-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_WaitLoadingIdleThenEnter>.<upvalue:_DoEnterModeWithWatchdog>.<upvalue:_EnterMode>
DirectLoginLogic_OS.ResolveAndEnter__L593_633 = function(mode)
  _DbgSnapshot("_EnterMode begin mode=" .. tostring(mode))
  local ok = false
  if mode == MatchGameMode.TDMGameMode then
    log("EnterMode -> MP via IrisSafeHouse:EnterBattlefield")
    if Module.IrisSafeHouse and Module.IrisSafeHouse.EnterBattlefield then
      _ApplyLobbyContextForMode(mode)
      ok = Module.IrisSafeHouse:EnterBattlefield() ~= false
    else
      logerror("[DirectLoginLogic] _EnterMode MP: IrisSafeHouse.EnterBattlefield unavailable")
      return false
    end
  elseif mode == MatchGameMode.WorldGameMode then
    log("EnterMode -> SOL via IrisSafeHouse:EnterSafeHouseFlow")
    if Module.IrisSafeHouse and Module.IrisSafeHouse.EnterSafeHouseFlow then
      _ApplyLobbyContextForMode(mode)
      ok = Module.IrisSafeHouse:EnterSafeHouseFlow(true) ~= false
    else
      logerror("[DirectLoginLogic] _EnterMode SOL: IrisSafeHouse.EnterSafeHouseFlow unavailable")
      return false
    end
  elseif mode == MatchGameMode.BlackHawkDown then
    log("EnterMode -> BHD via IrisSafeHouse:EnterBHDHallFlow")
    if Module.IrisSafeHouse and Module.IrisSafeHouse.EnterBHDHallFlow then
      ok = Module.IrisSafeHouse:EnterBHDHallFlow() ~= false
    else
      logerror("[DirectLoginLogic] _EnterMode BHD: IrisSafeHouse.EnterBHDHallFlow unavailable")
      return false
    end
  else
    logerror("[DirectLoginLogic] _EnterMode unknown mode:", mode)
    return false
  end
  DirectLoginLogic.RecordLastEnteredMode(mode)
  _DbgSnapshot("_EnterMode end ok=" .. tostring(ok))
  return ok
end

-- Original source @DirectLoginLogic_OS.lua, lines 635-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_WaitLoadingIdleThenEnter>.<upvalue:_DoEnterModeWithWatchdog>
DirectLoginLogic_OS.ResolveAndEnter__L635_645 = function(mode)
  _DbgSnapshot("_DoEnterModeWithWatchdog mode=" .. tostring(mode))
  local ok = _EnterMode(mode)
  if not ok then
    logerror(_LOGIN_V2_DBG, "_DoEnterModeWithWatchdog failed mode=", mode)
    _FallbackToModeHallUI("enter_failed", mode)
    return
  end
  logerror(_LOGIN_V2_DBG, "_DoEnterModeWithWatchdog ok, start watchdog mode=", mode)
  _StartEnterStuckWatchdog(mode)
end

-- Original source @DirectLoginLogic_OS.lua, lines 648-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter].<upvalue:_WaitLoadingIdleThenEnter>
DirectLoginLogic_OS.ResolveAndEnter__L648_734 = function(mode)
  if not _autoEnteredOnce then
    logerror(_LOGIN_V2_DBG, "_WaitLoadingIdleThenEnter abort autoEnteredOnce reset")
    _ReleaseV2TransitionMaskIfHeld()
    return
  end
  local curFlow = Facade.GameFlowManager and Facade.GameFlowManager:GetCurrentGameFlow() or 0
  if curFlow ~= EGameFlowStageType.ModeHall then
    logerror(_LOGIN_V2_DBG, "_WaitLoadingIdleThenEnter abort flow=", _DbgFlowName(curFlow))
    _ReleaseV2TransitionMaskIfHeld()
    return
  end
  _AbortWaitLoadingEnter()
  local gen = _waitLoadingEnterGen
  local resolved = false

  local function cleanup(onFlowEnd)
    if onFlowEnd and GPGameLoadingDelegates then
      GPGameLoadingDelegates.OnGPGameLoadingFlowEnd:Remove(onFlowEnd)
    end
  end

  local function proceed(tag, onFlowEnd)
    if resolved or gen ~= _waitLoadingEnterGen then
      cleanup(onFlowEnd)
      return
    end
    resolved = true
    cleanup(onFlowEnd)
    if not _autoEnteredOnce then
      _ReleaseV2TransitionMaskIfHeld()
      return
    end
    curFlow = Facade.GameFlowManager and Facade.GameFlowManager:GetCurrentGameFlow() or 0
    if curFlow ~= EGameFlowStageType.ModeHall then
      logerror(_LOGIN_V2_DBG, "_WaitLoadingIdleThenEnter proceed abort flow=", _DbgFlowName(curFlow))
      _ReleaseV2TransitionMaskIfHeld()
      return
    end
    logerror(_LOGIN_V2_DBG, "_WaitLoadingIdleThenEnter proceed tag=", tag)
    Timer.DelayCall(0, function()
      _DoEnterModeWithWatchdog(mode)
    end)
  end

  if not GPGameLoadingDelegates then
    logerror(_LOGIN_V2_DBG, "_WaitLoadingIdleThenEnter no GPGameLoadingDelegates, enter next frame")
    Timer.DelayCall(0, function()
      proceed("no_delegates", nil)
    end)
    return
  end
  local onFlowEnd

  function onFlowEnd(result, reason)
    logerror(_LOGIN_V2_DBG, "OnGPGameLoadingFlowEnd wait", result, reason)
    if result == EDFLoadingFlowStepResult.EDFLFR_Success then
      proceed("flow_end_success", onFlowEnd)
    end
  end

  GPGameLoadingDelegates.OnGPGameLoadingFlowEnd:Add(onFlowEnd)
  local bStillLoading = DFMGameLoadingManager and DFMGameLoadingManager.IsLoading and DFMGameLoadingManager:IsLoading()
  logerror(_LOGIN_V2_DBG, "_WaitLoadingIdleThenEnter wait flow Success, IsLoading=", tostring(bStillLoading))
  if not bStillLoading then
    logerror(_LOGIN_V2_DBG, "_WaitLoadingIdleThenEnter already idle -> proceed next frame")
    Timer.DelayCall(0, function()
      proceed("loading_already_idle", onFlowEnd)
    end)
  end
  Timer.DelayCall(LOADING_FLOW_WAIT_MAX_SEC, function()
    if resolved or gen ~= _waitLoadingEnterGen then
      return
    end
    logerror(_LOGIN_V2_DBG, "_WaitLoadingIdleThenEnter timeout -> fallback")
    _AbortWaitLoadingEnter()
    cleanup(onFlowEnd)
    _FallbackToModeHallUI("loading_flow_timeout", mode)
  end)
end

-- Original source @DirectLoginLogic_OS.lua, lines 747-811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:TryAutoEnterMode]
DirectLoginLogic_OS.TryAutoEnterMode__L747_811 = function()
  _DbgSnapshot("TryAutoEnterMode enter")
  DirectLoginLogic.EnsureOverseaHallUITableForFlow()
  local deferOk, defer = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginEntryDefer_OS")
  if deferOk and defer and defer.EnsureLobbyDeferGatesInstalled then
    defer.EnsureLobbyDeferGatesInstalled()
  end
  DirectLoginLogic._EnsureLobbyEnterListener()
  if not DirectLoginLogic.IsV2() then
    local status = DirectLoginLogic.IsFeatureEnabled() and "v1" or "disabled"
    Tracker.RecordFlowDecision(status, "")
    logerror(_LOGIN_V2_DBG, "TryAutoEnterMode return false status=", status)
    return false
  end
  if _autoEnteredOnce then
    log("TryAutoEnterMode: already auto-entered once, fall through to v1")
    Tracker.RecordFlowDecision("v2_skip_already_entered", "")
    logerror(_LOGIN_V2_DBG, "TryAutoEnterMode return false already_entered")
    return false
  end
  _autoEnteredOnce = true
  _ClaimV2TransitionMask()
  if Server.ModeHallServer and Server.ModeHallServer.IsModeDataFetched and Server.ModeHallServer:IsModeDataFetched() then
    logerror(_LOGIN_V2_DBG, "TryAutoEnterMode fast-path fetched=true")
    DirectLoginLogic._ResolveAndEnter("fetched")
    return true
  end
  log("TryAutoEnterMode: ModeData not yet fetched, wait up to", MODE_DATA_WAIT_TIMEOUT_SEC, "s")
  logerror(_LOGIN_V2_DBG, "TryAutoEnterMode slow-path wait=", MODE_DATA_WAIT_TIMEOUT_SEC, "s")
  Tracker.RecordFlowDecision("v2_waiting_mode_data", "")
  local resolved = false

  local function _DoResolve(reason)
    if resolved then
      return
    end
    resolved = true
    DirectLoginLogic._ResolveAndEnter(reason)
  end

  if Server.ModeHallServer and Server.ModeHallServer.WaitModeDataReady then
    Server.ModeHallServer:WaitModeDataReady(function(bSuccess)
      _DoResolve(bSuccess and "fetched_after_wait" or "fetched_failed")
    end)
  end
  Timer.DelayCall(MODE_DATA_WAIT_TIMEOUT_SEC, function()
    _DoResolve("timeout")
  end)
  return true
end

-- Original source @DirectLoginLogic_OS.lua, lines 816-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ReportFallbackMissingRes].<upvalue:_BuildModeResourceSnapshot>.<upvalue:_ModuleStateName>
DirectLoginLogic_OS.ReportFallbackMissingRes = function(state)
  if state == 0 then
    return "NeedCheck"
  elseif state == 1 then
    return "Ready"
  elseif state == 2 then
    return "NotReady"
  end
  return tostring(state)
end

-- Original source @DirectLoginLogic_OS.lua, lines 824-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ReportFallbackMissingRes].<upvalue:_BuildModeResourceSnapshot>.<upvalue:_QuestIdsToStr>
DirectLoginLogic_OS.ReportFallbackMissingRes__L824_833 = function(questIds)
  if type(questIds) ~= "table" then
    return tostring(questIds)
  end
  local parts = {}
  for _, id in ipairs(questIds) do
    parts[#parts + 1] = tostring(id)
  end
  return table.concat(parts, ",")
end

-- Original source @DirectLoginLogic_OS.lua, lines 835-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ReportFallbackMissingRes].<upvalue:_BuildModeResourceSnapshot>
DirectLoginLogic_OS.ReportFallbackMissingRes__L835_864 = function(tag)
  local solKey = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  local mpKey = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
  local coord = Module.ExpansionPackCoordinator
  local solState = LiteDownloadManager:GetModuleStateByModuleName(solKey)
  local mpState = LiteDownloadManager:GetModuleStateByModuleName(mpKey)
  local questIds = LiteDownloadManager.GetDownloadedQuestIDs and LiteDownloadManager:GetDownloadedQuestIDs() or nil
  return {
    tag = tag,
    solKey = solKey,
    mpKey = mpKey,
    liteSolDl = LiteDownloadManager:IsDownloadedByModuleName(solKey),
    liteMpDl = LiteDownloadManager:IsDownloadedByModuleName(mpKey),
    coordSolDl = coord and coord:IsDownloadedByModuleName(solKey) or nil,
    coordMpDl = coord and coord:IsDownloadedByModuleName(mpKey) or nil,
    solState = solState,
    mpState = mpState,
    solStateName = _ModuleStateName(solState),
    mpStateName = _ModuleStateName(mpState),
    solUnlocked = _IsModeUnlocked(MatchGameMode.WorldGameMode),
    mpUnlocked = _IsModeUnlocked(MatchGameMode.TDMGameMode),
    solAvail = _IsModeAvailable(MatchGameMode.WorldGameMode),
    mpAvail = _IsModeAvailable(MatchGameMode.TDMGameMode),
    solResDl = _IsModeResourceDownloaded(MatchGameMode.WorldGameMode),
    mpResDl = _IsModeResourceDownloaded(MatchGameMode.TDMGameMode),
    prefMode = Facade.ConfigManager:GetString("DOWNLOAD_BEFORELOGIN_GAME_MODE", ""),
    questIds = questIds,
    questIdsStr = _QuestIdsToStr(questIds)
  }
end

-- Original source @DirectLoginLogic_OS.lua, lines 866-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ReportFallbackMissingRes].<upvalue:_LogModeResourceSnapshot>
DirectLoginLogic_OS.ReportFallbackMissingRes__L866_875 = function(snap)
  if not snap then
    return
  end
  loginfo(_DL_RES_TRACE, "LoginSnap tag=", snap.tag, "solKey=", snap.solKey, "liteSolDl=", snap.liteSolDl, "coordSolDl=", snap.coordSolDl, "solState=", snap.solStateName, "solResDl=", snap.solResDl, "solUnlocked=", snap.solUnlocked, "solAvail=", snap.solAvail, "mpKey=", snap.mpKey, "liteMpDl=", snap.liteMpDl, "coordMpDl=", snap.coordMpDl, "mpState=", snap.mpStateName, "mpResDl=", snap.mpResDl, "mpAvail=", snap.mpAvail, "prefMode=", snap.prefMode, "questIds=", snap.questIdsStr)
end

-- Original source @DirectLoginLogic_OS.lua, lines 878-883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:CaptureLoginResourceSnapshot]
DirectLoginLogic_OS.CaptureLoginResourceSnapshot = function(tag)
  local snap = _BuildModeResourceSnapshot(tag or "login")
  _loginResourceSnapshot = snap
  _LogModeResourceSnapshot(snap)
  return snap
end

-- Original source @DirectLoginLogic_OS.lua, lines 885-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetLoginResourceSnapshot]
DirectLoginLogic_OS.GetLoginResourceSnapshot = function()
  return _loginResourceSnapshot
end

-- Original source @DirectLoginLogic_OS.lua, lines 897-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ReportFallbackMissingRes].<upvalue:_MountStateStr>
DirectLoginLogic_OS.ReportFallbackMissingRes__L897_905 = function(navId)
  if not navId then
    return "no-navid"
  end
  if not UIName2ID or not UIName2ID.GetIsMountedByID then
    return "no-api"
  end
  return UIName2ID.GetIsMountedByID(navId) and "mounted" or "MISSING"
end

-- Original source @DirectLoginLogic_OS.lua, lines 908-953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:ReportFallbackMissingRes]
DirectLoginLogic_OS.ReportFallbackMissingRes__L908_953 = function(tag, mode)
  mode = mode or _lastEnteredMode
  local snap = _BuildModeResourceSnapshot("fallback:" .. tostring(tag))
  _LogModeResourceSnapshot(snap)
  local modeName, modeState
  if mode == MatchGameMode.TDMGameMode then
    modeName, modeState = "MP", snap.mpStateName
  elseif mode == MatchGameMode.WorldGameMode then
    modeName, modeState = "SOL", snap.solStateName
  else
    modeName, modeState = tostring(mode), "?"
  end
  local hallNav = rawget(UIName2ID, "BattlefieldEntryMainPanel") and UIName2ID.BattlefieldEntryMainPanel
  local hdNav = rawget(UIName2ID, "HallPrepareRegionHD") and UIName2ID.HallPrepareRegionHD
  local hallUI = _MountStateStr(hallNav)
  local hdRegion = _MountStateStr(hdNav)
  local missing = {}
  if modeState ~= "Ready" and modeState ~= "?" then
    missing[#missing + 1] = modeName .. " match分包(" .. modeState .. ")"
  end
  if hallUI == "MISSING" then
    missing[#missing + 1] = "大厅主UI分包"
  end
  if hdRegion == "MISSING" then
    missing[#missing + 1] = "UI_HD分包(WBP_Hall_StartPC_OS等HD控件, BP应HD-gate或随MP组下发)"
  end
  local verdict
  if 0 < #missing then
    verdict = "真缺包(优先修): " .. table.concat(missing, " + ")
  else
    verdict = "match/UI 均就绪 -> 非资源缺失, 多为进厅时序: 冷加载慢于 watchdog 或 模式未对齐(默认SOL); 查 watchdog retry 次数 + ApplyLobbyContextForMode 是否生效"
  end
  logerror(_LOGIN_V2_DBG, "FALLBACK MISSING-RES REPORT tag=", tag, "mode=", modeName, "matchPak=", modeState, "hallUIBP=", hallUI, "hdRegion(UI_HD)=", hdRegion, "=> 结论:", verdict)
  return verdict
end

-- Original source @DirectLoginLogic_OS.lua, lines 957-994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_ResolveAndEnter]
DirectLoginLogic_OS.ResolveAndEnter__L957_994 = function(reason)
  _DbgSnapshot("_ResolveAndEnter enter reason=" .. tostring(reason))
  if not _autoEnteredOnce then
    log("_ResolveAndEnter aborted: autoEnteredOnce was reset, reason:", reason)
    logerror(_LOGIN_V2_DBG, "_ResolveAndEnter abort autoEnteredOnce reset reason=", reason)
    _ReleaseV2TransitionMaskIfHeld()
    return
  end
  local curFlow = Facade.GameFlowManager and Facade.GameFlowManager:GetCurrentGameFlow() or 0
  if curFlow ~= EGameFlowStageType.ModeHall then
    log("_ResolveAndEnter aborted: current flow is", curFlow, "not ModeHall, reason:", reason)
    logerror(_LOGIN_V2_DBG, "_ResolveAndEnter abort flow=", _DbgFlowName(curFlow), "reason=", reason)
    Tracker.RecordFlowDecision("v2_skip_flow_changed", reason or "")
    _ReleaseV2TransitionMaskIfHeld()
    return
  end
  DirectLoginLogic.CaptureLoginResourceSnapshot("ResolveAndEnter|" .. (reason or ""))
  local mode, source = DirectLoginLogic.ResolveTargetMode()
  if not mode then
    logerror("_ResolveAndEnter no target mode, source:", source, "reason:", reason)
    Tracker.RecordFlowDecision("v2_skip_no_target", source or "")
    _ReleaseV2TransitionMaskIfHeld()
    return
  end
  local sourceWithReason = (source or "") .. "|" .. (reason or "")
  log("_ResolveAndEnter: enter mode", mode, "source:", sourceWithReason)
  Tracker.RecordFlowDecision("v2_triggered", sourceWithReason)
  Timer.DelayCall(0, function()
    _WaitLoadingIdleThenEnter(mode)
  end)
end

-- Original source @DirectLoginLogic_OS.lua, lines 1000-1007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:RecordLastEnteredMode]
DirectLoginLogic_OS.RecordLastEnteredMode = function(mode)
  if mode == MatchGameMode.TDMGameMode or mode == MatchGameMode.WorldGameMode or mode == MatchGameMode.BlackHawkDown then
    Facade.ConfigManager:SetUserInt(KEY_LAST_MODE, mode)
    log("RecordLastEnteredMode", mode)
  end
end

-- Original source @DirectLoginLogic_OS.lua, lines 1012-1025.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_EnsureLobbyEnterListener].<upvalue:_OnGameFlowEnter>.<upvalue:_GetLobbyClientModeId>
DirectLoginLogic_OS.EnsureLobbyEnterListener = function(gameMode)
  if not gameMode or gameMode == 0 then
    return 0
  end
  if Facade and Facade.TableManager then
    local cfg = Facade.TableManager:GetTable("ModeHallGameConfig")
    if cfg then
      for _, v in pairs(cfg) do
        if v and not v.IsActivityMode and v.MatchModeID == gameMode then
          return v.MatchModeID
        end
      end
    end
  end
  return gameMode
end

-- Original source @DirectLoginLogic_OS.lua, lines 1035-1080.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_EnsureLobbyEnterListener].<upvalue:_OnGameFlowEnter>
DirectLoginLogic_OS.EnsureLobbyEnterListener__L1035_1080 = function(gameFlowType)
  local enteredMode
  if gameFlowType == EGameFlowStageType.Lobby then
    enteredMode = MatchGameMode.TDMGameMode
  elseif gameFlowType == EGameFlowStageType.SafeHouse then
    enteredMode = MatchGameMode.WorldGameMode
  elseif gameFlowType == EGameFlowStageType.LobbyBHD then
    enteredMode = MatchGameMode.BlackHawkDown
  elseif gameFlowType == EGameFlowStageType.Login then
    _autoEnteredOnce = false
    DirectLoginLogic.ResetHallUITableSession()
    _lastEnteredMode = nil
    local ok, logic = pcall(require, "DFM.Business.Module.IrisSafeHouseModule.UI.ModeHall_OS.ModeLobbyLogic_OS")
    if ok and logic and logic.ResetReportModeSwitchState then
      logic.ResetReportModeSwitchState()
    end
    return
  else
    return
  end
  DirectLoginLogic.RecordLastEnteredMode(enteredMode)
  if not IsBuildRegionCN() and not DirectLoginLogic.IsV2() and Server.ModeHallServer and Server.ModeHallServer.ReportModeSwitch then
    Server.ModeHallServer:ReportModeSwitch(enteredMode, _GetLobbyClientModeId(enteredMode))
  end
  Tracker.ReportLobbyEntered(enteredMode, _GetRegionRecommendedMode())
  Tracker.ReportLaunchStep_HallArrive()
  if not DirectLoginLogic.IsV2() and _lastEnteredMode ~= nil and _lastEnteredMode ~= enteredMode then
    Tracker.ReportModeSwitch(_lastEnteredMode, enteredMode)
  end
  _lastEnteredMode = enteredMode
end

-- Original source @DirectLoginLogic_OS.lua, lines 1082-1093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:_EnsureLobbyEnterListener]
DirectLoginLogic_OS.EnsureLobbyEnterListener__L1082_1093 = function()
  if _listenerRegistered then
    return
  end
  if not LuaGlobalEvents or not LuaGlobalEvents.evtGameFlowChangeEnter then
    return
  end
  LuaGlobalEvents.evtGameFlowChangeEnter:AddListener(_OnGameFlowEnter)
  _listenerRegistered = true
  log("Lobby enter listener registered")
  if Tracker.AutoMountListeners then
    Tracker.AutoMountListeners()
  end
end

-- Original source @DirectLoginLogic_OS.lua, lines 1109-1115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:SetModeSelectArrival]
DirectLoginLogic_OS.SetModeSelectArrival = function(arrivalType)
  if arrivalType ~= "passive" and arrivalType ~= "active" then
    return
  end
  _modeSelectArrivalType = arrivalType
  log("SetModeSelectArrival", arrivalType)
end

-- Original source @DirectLoginLogic_OS.lua, lines 1118-1122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetAndConsumeModeSelectArrival]
DirectLoginLogic_OS.GetAndConsumeModeSelectArrival = function()
  local t = _modeSelectArrivalType or "passive"
  _modeSelectArrivalType = "passive"
  return t
end

-- Original source @DirectLoginLogic_OS.lua, lines 1128-1134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugSetModeForceUnavailable].<upvalue:_ModeName>
DirectLoginLogic_OS.DebugSetModeForceUnavailable__L1128_1134 = function(mode)
  if mode == MatchGameMode.TDMGameMode then
    return "MP"
  end
  if mode == MatchGameMode.WorldGameMode then
    return "SOL"
  end
  if mode == MatchGameMode.BlackHawkDown then
    return "BHD"
  end
  if mode == nil or mode == 0 then
    return "<nil>"
  end
  return tostring(mode)
end

-- Original source @DirectLoginLogic_OS.lua, lines 1137-1222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:GetDebugInfo]
DirectLoginLogic_OS.GetDebugInfo__L1137_1222 = function()
  _EnsureForceUnavailableLoaded()
  local openid = _IsServerReady("SDKInfoServer") and Server.SDKInfoServer:GetOpenIdStr() or ""
  local localLast = _GetLocalLastMode()
  local recom = _GetRegionRecommendedMode()
  local resolved, resolvedSource = DirectLoginLogic.ResolveTargetMode()
  local effectiveTagId = DirectLoginLogic.GetEffectiveV2ExpTagId()
  local hasV2Tag = 0 < effectiveTagId and _IsServerReady("AccountServer") and Server.AccountServer:CheckExpTagIdValid(effectiveTagId) and true or false
  local expTagIdOverride = _GetExpTagIdOverride()
  local serverLast = _GetServerLastMode()
  local serverFetched = _IsServerReady("ModeHallServer") and Server.ModeHallServer.IsModeDataFetched and Server.ModeHallServer:IsModeDataFetched() or false
  local friendCount = _IsServerReady("ModeHallServer") and Server.ModeHallServer.GetFriendPlayingList and #Server.ModeHallServer:GetFriendPlayingList() or 0
  local availableModes = _BuildAvailableMainModes()
  local availableNames = {}
  for _, m in ipairs(availableModes) do
    table.insert(availableNames, _ModeName(m))
  end
  local forcedUnavailable = {}
  for mode, _ in pairs(_debugForcedUnavailable) do
    table.insert(forcedUnavailable, _ModeName(mode))
  end
  table.sort(forcedUnavailable)
  return {
    IsBuildRegionCN = IsBuildRegionCN(),
    IsFeatureEnabled = DirectLoginLogic.IsFeatureEnabled(),
    KillSwitch = Facade.ConfigManager:GetBoolean(KEY_KILL_SWITCH, false),
    ForceV2 = Facade.ConfigManager:GetBoolean(KEY_FORCE_V2, false),
    OpenId = openid,
    V2ExpTagIdConst = MA3_V2_EXP_TAG_ID,
    V2ExpTagIdOverride = expTagIdOverride,
    V2ExpTagIdEffective = effectiveTagId,
    HasV2ExpTag = hasV2Tag,
    FlowID = DirectLoginLogic.GetFlowID(),
    IsV2 = DirectLoginLogic.IsV2(),
    ShouldUseOverseaHallUI = DirectLoginLogic.ShouldUseOverseaHallUI(),
    IsOverseaHallUIEnabled = (function()
      local cfg = Module.IrisSafeHouse and Module.IrisSafeHouse.Config
      if cfg and cfg.IsOverseaHallUIEnabled then
        return cfg:IsOverseaHallUIEnabled()
      end
      return false
    end)(),
    HallUITableApplied = (function()
      local ok, hallUITable = pcall(require, "DFM.Business.Module.IrisSafeHouseModule.OverseaHallUITable_OS")
      return ok and hallUITable.IsApplied and hallUITable.IsApplied() or false
    end)(),
    AutoEnteredOnce = _autoEnteredOnce,
    ListenerRegistered = _listenerRegistered,
    ModeDataWaitSec = MODE_DATA_WAIT_TIMEOUT_SEC,
    IsRegistered = _IsServerReady("AccountServer") and Server.AccountServer:GetPlayerRegisterState() ~= false,
    LocalLastMode = localLast,
    LocalLastModeName = _ModeName(localLast),
    ServerLastMode = serverLast,
    ServerLastModeName = _ModeName(serverLast),
    ServerDataFetched = serverFetched,
    FriendPlayingCount = friendCount,
    RegionRecomMode = recom,
    RegionRecomModeName = _ModeName(recom),
    IsMPAvailable = _IsModeAvailable(MatchGameMode.TDMGameMode),
    IsSOLAvailable = _IsModeAvailable(MatchGameMode.WorldGameMode),
    IsBHDAvailable = _IsModeAvailable(MatchGameMode.BlackHawkDown),
    IsMPUnlocked = _IsModeUnlocked(MatchGameMode.TDMGameMode),
    IsSOLUnlocked = _IsModeUnlocked(MatchGameMode.WorldGameMode),
    IsBHDUnlocked = _IsModeUnlocked(MatchGameMode.BlackHawkDown),
    IsMPDownloaded = _IsModeResourceDownloaded(MatchGameMode.TDMGameMode),
    IsSOLDownloaded = _IsModeResourceDownloaded(MatchGameMode.WorldGameMode),
    IsBHDDownloaded = _IsModeResourceDownloaded(MatchGameMode.BlackHawkDown),
    AvailableMainModes = availableNames,
    ForcedUnavailable = forcedUnavailable,
    ResolvedTargetMode = resolved,
    ResolvedTargetName = _ModeName(resolved),
    ResolvedTargetSource = resolvedSource or "",
    CurGameFlow = Facade.GameFlowManager and Facade.GameFlowManager:GetCurrentGameFlow() or 0
  }
end

-- Original source @DirectLoginLogic_OS.lua, lines 1224-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugSetForceV2]
DirectLoginLogic_OS.DebugSetForceV2 = function(bOn)
  Facade.ConfigManager:SetBoolean(KEY_FORCE_V2, bOn and true or false)
  log("DebugSetForceV2", bOn)
end

-- Original source @DirectLoginLogic_OS.lua, lines 1229-1232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugSetKillSwitch]
DirectLoginLogic_OS.DebugSetKillSwitch = function(bOn)
  Facade.ConfigManager:SetBoolean(KEY_KILL_SWITCH, bOn and true or false)
  log("DebugSetKillSwitch", bOn)
end

-- Original source @DirectLoginLogic_OS.lua, lines 1234-1237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugClearLocalLastMode]
DirectLoginLogic_OS.DebugClearLocalLastMode = function()
  Facade.ConfigManager:SetUserInt(KEY_LAST_MODE, 0)
  log("DebugClearLocalLastMode")
end

-- Original source @DirectLoginLogic_OS.lua, lines 1242-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugSetExpTagIdOverride]
DirectLoginLogic_OS.DebugSetExpTagIdOverride = function(id)
  local v = id and 0 < id and id or 0
  Facade.ConfigManager:SetUserInt(KEY_EXP_TAG_OVERRIDE, v)
  if v == 0 then
    log("DebugSetExpTagIdOverride <cleared>")
  else
    log("DebugSetExpTagIdOverride", v)
  end
end

-- Original source @DirectLoginLogic_OS.lua, lines 1252-1255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugClearExpTagIdOverride]
DirectLoginLogic_OS.DebugClearExpTagIdOverride = function()
  Facade.ConfigManager:SetUserInt(KEY_EXP_TAG_OVERRIDE, 0)
  log("DebugClearExpTagIdOverride")
end

-- Original source @DirectLoginLogic_OS.lua, lines 1261-1271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugSetModeForceUnavailable]
DirectLoginLogic_OS.DebugSetModeForceUnavailable__L1261_1271 = function(mode, bUnavailable)
  if mode == nil or mode == 0 then
    return
  end
  _EnsureForceUnavailableLoaded()
  if bUnavailable then
    _debugForcedUnavailable[mode] = true
  else
    _debugForcedUnavailable[mode] = nil
  end
  _SaveForceUnavailable()
  log("DebugSetModeForceUnavailable", _ModeName(mode), bUnavailable and "true" or "false")
end

-- Original source @DirectLoginLogic_OS.lua, lines 1273-1278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS][string:DebugClearAllForceUnavailable]
DirectLoginLogic_OS.DebugClearAllForceUnavailable__L1273_1278 = function()
  _debugForcedUnavailable = {}
  _forceUnavailableLoaded = true
  _SaveForceUnavailable()
  log("DebugClearAllForceUnavailable")
end

return DirectLoginLogic_OS
