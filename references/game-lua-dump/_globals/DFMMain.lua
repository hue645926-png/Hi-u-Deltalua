-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFMMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFMMain = {}

-- Original source @DFMMain.lua, lines 15-17.
-- First live path: PRIMARY._G[string:OnWorldCleanup].<upvalue:log>
DFMMain.OnWorldCleanup = function(...)
  print("[DFMMain Business]  ", ...)
end

-- Original source @DFMMain.lua, lines 37-39.
-- First live path: PRIMARY._G[string:GFStandalone_Init]
DFMMain.GFStandalone_Init = function()
  EntranceFlow.StandaloneEntrance(IsNewGameFlowLifeTime())
end

-- Original source @DFMMain.lua, lines 41-43.
-- First live path: PRIMARY._G[string:IsStandalone]
DFMMain.IsStandalone = function()
  return EntranceFlow.bStanalone
end

-- Original source @DFMMain.lua, lines 45-47.
-- First live path: PRIMARY._G[string:IsNewGameFlowLifeTime]
DFMMain.IsNewGameFlowLifeTime = function()
  return GetGameInstance().NewGameFlowLifeTime and true or false
end

-- Original source @DFMMain.lua, lines 49-53.
-- First live path: PRIMARY._G[string:IsWorldTypePIE]
DFMMain.IsWorldTypePIE = function()
  local world = GetWorld()
  local netMode = ULuautils.GetWorldType(world)
  return netMode == 3
end

-- Original source @DFMMain.lua, lines 55-59.
-- First live path: PRIMARY._G[string:IsNetModeStandalone]
DFMMain.IsNetModeStandalone = function()
  local world = GetWorld()
  local netMode = ULuautils.GetWorldNetMode(world)
  return netMode == 0
end

-- Original source @DFMMain.lua, lines 61-63.
-- First live path: PRIMARY._G[string:IsStandaloneGame]
DFMMain.IsStandaloneGame = function()
  return not IsWorldTypePIE() and IsNetModeStandalone()
end

-- Original source @DFMMain.lua, lines 68-72.
-- First live path: PRIMARY._G[string:GLS_LuaWarmup]
DFMMain.GLS_LuaWarmup = function()
  print("GLS_LuaWarmup()")
  EntranceFlow.LuaWarmupEntrance()
end

-- Original source @DFMMain.lua, lines 76-79.
-- First live path: PRIMARY._G[string:GFHotfix_InitHotfixBusiness]
DFMMain.GFHotfix_InitHotfixBusiness = function()
  print("GFHotfix_InitHotfixBusiness called version 171142")
  EntranceFlow.HotFixEntrance()
end

-- Original source @DFMMain.lua, lines 83-86.
-- First live path: PRIMARY._G[string:GFHotfix_InitGCloudBusiness]
DFMMain.GFHotfix_InitGCloudBusiness = function()
  print("GFHotfix_InitGCloudBusiness called version 17:42")
end

-- Original source @DFMMain.lua, lines 90-92.
-- First live path: PRIMARY._G[string:GFDeviceCheck_CheckDevice]
DFMMain.GFDeviceCheck_CheckDevice = function()
  EntranceFlow.DeviceCheckEntrance()
end

-- Original source @DFMMain.lua, lines 96-98.
-- First live path: PRIMARY._G[string:GFInstallPathCheck_CheckPath]
DFMMain.GFInstallPathCheck_CheckPath = function()
  EntranceFlow.InstallPathCheckEntrance()
end

-- Original source @DFMMain.lua, lines 102-104.
-- First live path: PRIMARY._G[string:GFVersionUpdate_InitVersionUpdateBusiness]
DFMMain.GFVersionUpdate_InitVersionUpdateBusiness = function()
  EntranceFlow.VersionUpdateEntrance()
end

-- Original source @DFMMain.lua, lines 108-110.
-- First live path: PRIMARY._G[string:GFVersionUpdate_InitPufferUpdateBusiness]
DFMMain.GFVersionUpdate_InitPufferUpdateBusiness = function()
  EntranceFlow.PufferUpdateEntrance()
end

-- Original source @DFMMain.lua, lines 114-116.
-- First live path: PRIMARY._G[string:GFLogin_InitPreloadBusiness]
DFMMain.GFLogin_InitPreloadBusiness = function()
  EntranceFlow.PreloadEntrance()
end

-- Original source @DFMMain.lua, lines 118-120.
-- First live path: PRIMARY._G[string:GGPUDriverWarningAndQuitHD]
DFMMain.GGPUDriverWarningAndQuitHD = function()
  EntranceFlow.GPUDriverWarningAndQuitHD()
end

-- Original source @DFMMain.lua, lines 122-124.
-- First live path: PRIMARY._G[string:GCheckSystemVersionHD]
DFMMain.GCheckSystemVersionHD = function()
  EntranceFlow.CheckSystemVersionHD()
end

-- Original source @DFMMain.lua, lines 126-128.
-- First live path: PRIMARY._G[string:GCheckSystemVersionAndGPUDriverHD]
DFMMain.GCheckSystemVersionAndGPUDriverHD = function()
  EntranceFlow.CheckSystemVersionAndGPUDriverHD()
end

-- Original source @DFMMain.lua, lines 130-134.
-- First live path: PRIMARY._G[string:GMemoryWarningHD]
DFMMain.GMemoryWarningHD = function()
  if DFHD_LUA == 1 then
    EntranceFlow.MemoryWarningHD()
  end
end

-- Original source @DFMMain.lua, lines 136-140.
-- First live path: PRIMARY._G[string:GVideoMemoryWarningHD]
DFMMain.GVideoMemoryWarningHD = function()
  if DFHD_LUA == 1 then
    EntranceFlow.VideoMemoryWarningHD()
  end
end

-- Original source @DFMMain.lua, lines 142-146.
-- First live path: PRIMARY._G[string:GCheckHardwareModelHD]
DFMMain.GCheckHardwareModelHD = function()
  if DFHD_LUA == 1 then
    EntranceFlow.CheckHardwareModelHD()
  end
end

-- Original source @DFMMain.lua, lines 148-152.
-- First live path: PRIMARY._G[string:GGPUCrashDebuggingWarningHD]
DFMMain.GGPUCrashDebuggingWarningHD = function()
  if DFHD_LUA == 1 then
    EntranceFlow.GPUCrashDebuggingWarning()
  end
end

-- Original source @DFMMain.lua, lines 156-158.
-- First live path: PRIMARY._G[string:GFLogin_InitLoginBusiness]
DFMMain.GFLogin_InitLoginBusiness = function(bInGameDebug)
  EntranceFlow.LoginEntrance(bInGameDebug)
end

-- Original source @DFMMain.lua, lines 162-164.
-- First live path: PRIMARY._G[string:GFLogin_InitLobbyBusiness]
DFMMain.GFLogin_InitLobbyBusiness = function()
  EntranceFlow.LobbyEntrance()
end

-- Original source @DFMMain.lua, lines 168-170.
-- First live path: PRIMARY._G[string:GFPostLaunch_InitBusiness]
DFMMain.GFPostLaunch_InitBusiness = function()
  EntranceFlow.PostLaunchEntrance()
end

-- Original source @DFMMain.lua, lines 176-178.
-- First live path: PRIMARY._G[string:FS_ModeHallFetchServerBusiness]
DFMMain.FS_ModeHallFetchServerBusiness = function()
  EntranceFlow.ServerFetchEntrance()
end

-- Original source @DFMMain.lua, lines 180-182.
-- First live path: PRIMARY._G[string:DoFetchServerBusiness]
DFMMain.DoFetchServerBusiness = function()
  EntranceFlow.DoServerFetchEntrance()
end

-- Original source @DFMMain.lua, lines 184-187.
-- First live path: PRIMARY._G[string:FS_LuaReLoadLocalizationData]
DFMMain.FS_LuaReLoadLocalizationData = function()
  EntranceFlow.SwitchLocEntrance()
end

-- Original source @DFMMain.lua, lines 195-198.
-- First live path: PRIMARY._G[string:InitInGameDebugBusiness]
DFMMain.InitInGameDebugBusiness = function()
  logwarning("DFMGameInstance InitInGameDebugBusiness")
  EntranceFlow.InGameDebugEntrance()
end

-- Original source @DFMMain.lua, lines 201-203.
-- First live path: PRIMARY._G[string:InitSingleLobbyBusiness]
DFMMain.InitSingleLobbyBusiness = function()
  EntranceFlow.SingleLobbyEntrance()
end

-- Original source @DFMMain.lua, lines 208-210.
-- First live path: PRIMARY._G[string:ShutDownBusiness]
DFMMain.ShutDownBusiness = function()
  EntranceFlow.ShutDownBusinessEntrance()
end

-- Original source @DFMMain.lua, lines 216-218.
-- First live path: PRIMARY._G[string:LFS_RestartLoginBusiness]
DFMMain.LFS_RestartLoginBusiness = function()
  EntranceFlow.RestartLoginBusinessEntrance()
end

-- Original source @DFMMain.lua, lines 220-223.
-- First live path: PRIMARY._G[string:LFS_ReconnectServer]
DFMMain.LFS_ReconnectServer = function()
  EntranceFlow.DoReconnectEntrance()
end

-- Original source @DFMMain.lua, lines 225-227.
-- First live path: PRIMARY._G[string:LFS_RestartLobbyBusiness]
DFMMain.LFS_RestartLobbyBusiness = function()
  EntranceFlow.RestartLobbyBusinessEntrance()
end

-- Original source @DFMMain.lua, lines 233-235.
-- First live path: PRIMARY._G[string:GetWorld]
DFMMain.GetWorld = function()
  return __World
end

-- Original source @DFMMain.lua, lines 237-241.
-- First live path: PRIMARY._G[string:IsCurrentWorldValid]
DFMMain.IsCurrentWorldValid = function()
  local LevelName = UGameplayStatics.GetCurrentLevelName(GetGameInstance(), true)
  return string.find(LevelName, "Untitled") == nil
end

-- Original source @DFMMain.lua, lines 243-246.
-- First live path: PRIMARY._G[string:IsLoadingWorld]
DFMMain.IsLoadingWorld = function()
  local LevelName = UGameplayStatics.GetCurrentLevelName(GetGameInstance(), true)
  return LevelName == "LoadingMap"
end

-- Original source @DFMMain.lua, lines 248-250.
-- First live path: PRIMARY._G[string:IsInEditor]
DFMMain.IsInEditor = function()
  return _WITH_EDITOR == 1
end

-- Original source @DFMMain.lua, lines 252-254.
-- First live path: PRIMARY._G[string:IsHD]
DFMMain.IsHD = function()
  return DFHD_LUA == 1
end

-- Original source @DFMMain.lua, lines 256-258.
-- First live path: PRIMARY._G[string:IsMobile]
DFMMain.IsMobile = function()
  return PLATFORM_ANDROID == 1 or PLATFORM_OPENHARMONY == 1 or PLATFORM_IOS == 1
end

-- Original source @DFMMain.lua, lines 260-262.
-- First live path: PRIMARY._G[string:IsIOS]
DFMMain.IsIOS = function()
  return PLATFORM_IOS == 1
end

-- Original source @DFMMain.lua, lines 265-267.
-- First live path: PRIMARY._G[string:IsWindows]
DFMMain.IsWindows = function()
  return DFHD_LUA == 1 and PLATFORM_WINDOWS == 1
end

-- Original source @DFMMain.lua, lines 270-272.
-- First live path: PRIMARY._G[string:IsXSX]
DFMMain.IsXSX = function()
  return DFCONSOLE_LUA == 1 and PLATFORM_XSX == 1
end

-- Original source @DFMMain.lua, lines 275-277.
-- First live path: PRIMARY._G[string:IsXSS]
DFMMain.IsXSS = function()
  return DFCONSOLE_LUA == 1 and PLATFORM_XSS == 1
end

-- Original source @DFMMain.lua, lines 280-282.
-- First live path: PRIMARY._G[string:IsXboxSeries]
DFMMain.IsXboxSeries = function()
  return IsXSX() or IsXSS()
end

-- Original source @DFMMain.lua, lines 285-287.
-- First live path: PRIMARY._G[string:IsPS5Basic]
DFMMain.IsPS5Basic = function()
  return DFCONSOLE_LUA == 1 and PLATFORM_PS5 == 1
end

-- Original source @DFMMain.lua, lines 290-292.
-- First live path: PRIMARY._G[string:IsPS5Pro]
DFMMain.IsPS5Pro = function()
  return DFCONSOLE_LUA == 1 and PLATFORM_PS5_PRO == 1
end

-- Original source @DFMMain.lua, lines 295-297.
-- First live path: PRIMARY._G[string:IsPS5Family]
DFMMain.IsPS5Family = function()
  return IsPS5Basic() or IsPS5Pro()
end

-- Original source @DFMMain.lua, lines 299-301.
-- First live path: PRIMARY._G[string:IsConsole]
DFMMain.IsConsole = function()
  return DFCONSOLE_LUA == 1
end

-- Original source @DFMMain.lua, lines 303-309.
-- First live path: PRIMARY._G[string:TestConfigFunction]
DFMMain.TestConfigFunction = function(flag_key, value)
  flag_key = setdefault(flag_key, "TestConfigFunction")
  logerror("Begin TestConfigFunction -", flag_key, value)
  logerror("TestConfigFunction Before -", Facade.ConfigManager:GetString(flag_key, ""))
  Facade.ConfigManager:SetString(flag_key, value)
  logerror("TestConfigFunction After -", Facade.ConfigManager:GetString(flag_key, ""))
end

-- Original source @DFMMain.lua, lines 311-321.
-- First live path: PRIMARY._G[string:TestConfigFunctionAndReset]
DFMMain.TestConfigFunctionAndReset = function(flag_key, value)
  flag_key = setdefault(flag_key, "TestConfigFunction")
  logerror("Begin TestConfigFunction -", flag_key, value)
  logerror("TestConfigFunction Before -", Facade.ConfigManager:GetString(flag_key, ""))
  Facade.ConfigManager:SetString(flag_key, value)
  logerror("TestConfigFunction After -", Facade.ConfigManager:GetString(flag_key, ""))
  local UGPConfigSaveBlueprintLibrary = import("GPConfigSaveBlueprintLibrary")
  UGPConfigSaveBlueprintLibrary.FlushSaveConfig()
  local UGameSDKStatics = import("GameSDKStatics")
  UGameSDKStatics.StartNewApplication("/app0/eboot.bin", "")
end

-- Original source @DFMMain.lua, lines 324-332.
-- First live path: PRIMARY._G[string:ConsoleHotfixLog]
DFMMain.ConsoleHotfixLog = function(format, ...)
  local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMHotUpdate)
  if not VersionUtil.IsRelease() then
    local errMsg = "错误! ConsoleHotfixLog未删除，合回Stable后是否忘记将其删除了？.\n" .. debug.traceback()
    logerror(errMsg)
  else
    logerror("!!!Console Hotfix Log!!!", string.format(format, ...))
  end
end

-- Original source @DFMMain.lua, lines 335-341.
-- First live path: PRIMARY._G[string:IsWeGameEnabled]
DFMMain.IsWeGameEnabled = function()
  local UGameSDKStatics = import("GameSDKStatics")
  if UGameSDKStatics.GetWeGameSDKEnabled then
    return UGameSDKStatics.GetWeGameSDKEnabled()
  end
  return false
end

-- Original source @DFMMain.lua, lines 345-350.
-- First live path: PRIMARY._G[string:IsCollectingPerformanceData]
DFMMain.IsCollectingPerformanceData = function()
  local LuaSymbolTool = require("DFM.YxFramework.Plugin.Performance.LuaSymbolTool")
  if LuaSymbolTool then
    return LuaSymbolTool.IsLuaSymbolOn()
  end
end

-- Original source @DFMMain.lua, lines 352-354.
-- First live path: PRIMARY._G[string:IsChannelStoreAPK]
DFMMain.IsChannelStoreAPK = function()
  return CHANNEL_STORE_BASE_APK
end

-- Original source @DFMMain.lua, lines 363-365.
-- First live path: PRIMARY._G[string:IsBuildRegionCN]
DFMMain.IsBuildRegionCN = function()
  return BUILD_REGION_CN or BUILD_REGION_CN_EXPER or BUILD_REGION_CN_MATCH
end

-- Original source @DFMMain.lua, lines 368-370.
-- First live path: PRIMARY._G[string:IsBuildRegionGlobal]
DFMMain.IsBuildRegionGlobal = function()
  return BUILD_REGION_GLOBAL or BUILD_REGION_GLOBAL_EXPER or BUILD_REGION_GLOBAL_MATCH
end

-- Original source @DFMMain.lua, lines 373-375.
-- First live path: PRIMARY._G[string:IsBuildRegionGA]
DFMMain.IsBuildRegionGA = function()
  return BUILD_REGION_GA or BUILD_REGION_GA_EXPER
end

-- Original source @DFMMain.lua, lines 384-397.
-- First live path: PRIMARY._G[string:OnLuaHandleUEPreGC].<upvalue:_GCStepLoop>
DFMMain.OnLuaHandleUEPreGC = function()
  local getPlatformTimeSecond = _ENV.getPlatformTimeSecond
  local collectgarbage = _ENV.collectgarbage
  local stepResult = false
  local startTime = getPlatformTimeSecond()
  local endTime = startTime
  repeat
    stepResult = collectgarbage("step", 10)
    endTime = getPlatformTimeSecond()
  until stepResult or 0.001 < endTime - startTime
  return stepResult
end

-- Original source @DFMMain.lua, lines 399-410.
-- First live path: PRIMARY._G[string:OnLuaHandleUEPreGC].<upvalue:_OnGCStep>
DFMMain.OnLuaHandleUEPreGC__L399_410 = function()
  _GCStepCount = _GCStepCount + 1
  local startTime = getPlatformTimeSecond()
  local stepResult = _GCStepLoop()
  local endTime = getPlatformTimeSecond()
  _GCTotalTime = _GCTotalTime + endTime - startTime
  if stepResult then
    _GCStepTimer:Stop()
    _GCStepTimer = nil
    loginfo(string.format("lua gc step total time: %f ms, count：%d", _GCTotalTime * 1000, _GCStepCount))
  end
end

-- Original source @DFMMain.lua, lines 412-437.
-- First live path: PRIMARY._G[string:OnLuaHandleUEPreGC]
DFMMain.OnLuaHandleUEPreGC__L412_437 = function()
  if DFHD_LUA == 1 and Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
    if not _GCStepTimer then
      local stepResult = _GCStepLoop()
      _GCStepCount = 1
      _GCTotalTime = 0
      if stepResult then
        return
      end
      local timer = Timer:NewIns(0.001, 0)
      timer:AddListener(_OnGCStep)
      timer:Start()
      _GCStepTimer = timer
    end
    loginfo("[OnLuaHandleUEPreGC]")
  end
end

-- Original source @DFMMain.lua, lines 440-457.
-- First live path: PRIMARY._G[string:OnWorldCleanup]
DFMMain.OnWorldCleanup__L440_457 = function(world, bSessionEnded, bCleanupResources)
  log("OnWorldCleanup", world, bSessionEnded, bCleanupResources)
  if world == GetWorld() and IsCurrentWorldValid() and not IsLoadingWorld() then
    local levelName = UGameplayStatics.GetCurrentLevelName(GetGameInstance(), true)
    log("Actual cleanup at main world clean up.", levelName, Facade.GameFlowManager:GetCurrentGameFlow())
    if DFMGlobalEvents then
      DFMGlobalEvents.evtWorldCleanUp:Invoke(world, bSessionEnded, bCleanupResources)
    end
    if LuaGlobalEvents then
      LuaGlobalEvents.evtBeforeManagerCleanUp:Invoke()
      LuaGlobalEvents.evtPostManagerCleanUp:Invoke()
    end
    EntranceFlow.DoForceCleanUpObjects()
    ImportHelper.ClearAllCacheStr()
  end
end

-- Original source @DFMMain.lua, lines 459-492.
-- First live path: PRIMARY._G[string:UECall_OnPostCleanupDynamicObjects]
DFMMain.UECall_OnPostCleanupDynamicObjects = function()
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if currentGameFlow ~= EGameFlowStageType.Game and not Facade.GameFlowManager:CheckMainFlowSOL(currentGameFlow) and currentGameFlow ~= EGameFlowStageType.GameSettlement then
    if DFMGlobalEvents then
      DFMGlobalEvents.evtCleanUpDynamicObj:Invoke()
    end
    if LuaGlobalEvents then
      LuaGlobalEvents.evtBeforeManagerCleanUp:Invoke()
      LuaGlobalEvents.evtPostManagerCleanUp:Invoke()
    end
    EntranceFlow.DoForceCleanUpObjects()
    ImportHelper.ClearAllCacheStr()
    if IsMobile() then
      local ULuaSubsystem = import("LuaSubsystem")
      local aliveCount = ULuaSubsystem.GetUObjectCount()
      local pendingDestoryObjectNum = ULuaSubsystem.GetUObjectPendingDestoryObjectNum()
      local totalCount = aliveCount + pendingDestoryObjectNum
      local maxCount = 300000
      logerror("UECall_OnPostCleanupDynamicObjects", aliveCount, pendingDestoryObjectNum, totalCount, maxCount)
      if totalCount > maxCount then
        ULuaSubsystem.LuaCallTrimMemory()
      end
    end
  end
  logerror("UECall_OnPostCleanupDynamicObjects ", Facade.GameFlowManager:GetCurrentGameFlow(), " ", Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game)
end

-- Original source @DFMMain.lua, lines 499-501.
-- First live path: PRIMARY._G[string:Ctor]
DFMMain.Ctor = function(classpath, inscpp, ...)
  return EntranceCppBind.CtorBind(classpath, inscpp, ...)
end

-- Original source @DFMMain.lua, lines 505-507.
-- First live path: PRIMARY._G[string:Call]
DFMMain.Call = function(functionName, inscpp, ...)
  return EntranceCppBind.Call(functionName, inscpp, ...)
end

-- Original source @DFMMain.lua, lines 513-515.
-- First live path: PRIMARY._G[string:LuaIsModuleValid]
DFMMain.LuaIsModuleValid = function(moduleName)
  return Facade.ModuleManager:IsModuleValid(moduleName)
end

-- Original source @DFMMain.lua, lines 517-519.
-- First live path: PRIMARY._G[string:LuaCallModuleFunction]
DFMMain.LuaCallModuleFunction = function(moduleName, funcName, ...)
  return Facade.ModuleManager:CallModuleFunction(moduleName, funcName, ...)
end

-- Original source @DFMMain.lua, lines 524-528.
-- First live path: PRIMARY._G[string:UECall_ShowCommonTip]
DFMMain.UECall_ShowCommonTip = function(text, duration, bPositive, bDFMShow, bDFHDShow)
  if EntranceFlow.bBaseInit then
    Module.CommonTips:ShowSimpleTip(text, duration, bPositive, bDFMShow, bDFHDShow)
  end
end

-- Original source @DFMMain.lua, lines 530-534.
-- First live path: PRIMARY._G[string:UECall_HideActiveCommonTips]
DFMMain.UECall_HideActiveCommonTips = function()
  if EntranceFlow.bBaseInit then
    Module.CommonTips:HideActiveTips()
  end
end

-- Original source @DFMMain.lua, lines 536-538.
-- First live path: PRIMARY._G[string:UECall_ShowConfirmWindowWithSingleBtn]
DFMMain.UECall_ShowConfirmWindowWithSingleBtn = function(text)
  Module.CommonTips:ShowConfirmWindowWithSingleBtn(text)
end

-- Original source @DFMMain.lua, lines 540-543.
-- First live path: PRIMARY._G[string:UECall_PrintCoStack]
DFMMain.UECall_PrintCoStack = function()
  print("====================== UECall_PrintCoStack ======================")
  LogUtil.LogTraceback()
end

-- Original source @DFMMain.lua, lines 545-547.
-- First live path: PRIMARY._G[string:UECall_QuitFromGame]
DFMMain.UECall_QuitFromGame = function()
  print("UECall_QuitFromGame: QuitFromGame", true)
end

-- Original source @DFMMain.lua, lines 549-551.
-- First live path: PRIMARY._G[string:UECall_CommitTransition]
DFMMain.UECall_CommitTransition = function(bShow, AnimSpeedScale)
  Facade.UIManager:CommitTransition(bShow)
end

-- Original source @DFMMain.lua, lines 554-556.
-- First live path: PRIMARY._G[string:UECall_CreateHUD_ADFMHUD_OnConstruction]
DFMMain.UECall_CreateHUD_ADFMHUD_OnConstruction = function(hudTable, baseHudTable)
  EntranceFlow.HUDOnConstructionEntrance(hudTable, baseHudTable)
end

-- Original source @DFMMain.lua, lines 558-560.
-- First live path: PRIMARY._G[string:UECall_CreateHUD_ADFMHUD_BeginPlay]
DFMMain.UECall_CreateHUD_ADFMHUD_BeginPlay = function(hudTable, baseHudTable)
  EntranceFlow.HUDBeginPlayEntrance(hudTable, baseHudTable)
end

-- Original source @DFMMain.lua, lines 562-564.
-- First live path: PRIMARY._G[string:UECall_CreateHUD_ADFMHUD_StartInGame]
DFMMain.UECall_CreateHUD_ADFMHUD_StartInGame = function(hudTable, baseHudTable)
  EntranceFlow.HUDStartInGameEntrance(hudTable, baseHudTable)
end

-- Original source @DFMMain.lua, lines 566-568.
-- First live path: PRIMARY._G[string:UECall_DeleteHUD_ADFMHUD_EndPlay]
DFMMain.UECall_DeleteHUD_ADFMHUD_EndPlay = function(hudTable, baseHudTable)
  EntranceFlow.HUDEndPlayEntrance(hudTable, baseHudTable)
end

-- Original source @DFMMain.lua, lines 570-572.
-- First live path: PRIMARY._G[string:UECall_CreateHUD_AIrisWorldHUD_PreloadRuleHud]
DFMMain.UECall_CreateHUD_AIrisWorldHUD_PreloadRuleHud = function(hudTable, baseHudTable)
  EntranceFlow.HUDPreloadRuleEntrance(hudTable, baseHudTable)
end

-- Original source @DFMMain.lua, lines 574-576.
-- First live path: PRIMARY._G[string:UECall_DeleteHUD_AIrisWorldHUD_DeletePanels]
DFMMain.UECall_DeleteHUD_AIrisWorldHUD_DeletePanels = function(hudTable, baseHudTable)
  EntranceFlow.HUDDeletePanelsEntrance(hudTable, baseHudTable)
end

-- Original source @DFMMain.lua, lines 578-580.
-- First live path: PRIMARY._G[string:UECall_DestroyAllHUD]
DFMMain.UECall_DestroyAllHUD = function()
  Facade.UIManager:GetLayerControllerByType(EUILayer.HUD):Reset()
end

-- Original source @DFMMain.lua, lines 584-587.
-- First live path: PRIMARY._G[string:UECall_LuaBroadcastKillCamExit]
DFMMain.UECall_LuaBroadcastKillCamExit = function()
  logerror("UECall_LuaBroadcastKillCamExit execute ")
  Module.Settlement.Config.Events.evtEliminationReplayEnd:Invoke()
end

-- Original source @DFMMain.lua, lines 594-597.
-- First live path: PRIMARY._G[string:UECall_GMHidePlayerInfoHint]
DFMMain.UECall_GMHidePlayerInfoHint = function()
  logerror("UECall_GMHidePlayerInfoHint execute ")
  Module.GM:ClosePlayerInfoHint()
end

-- Original source @DFMMain.lua, lines 599-602.
-- First live path: PRIMARY._G[string:UECall_GMHideRightTopDeviceInfo]
DFMMain.UECall_GMHideRightTopDeviceInfo = function()
  logerror("UECall_GMHideRightTopDeviceInfo execute ")
  Module.SystemSetting:SetDataByIDHD("Display_PerformanceStatus", false, false)
end

-- Original source @DFMMain.lua, lines 604-608.
-- First live path: PRIMARY._G[string:UECall_ForceCloseLoadingBGM_InReplay]
DFMMain.UECall_ForceCloseLoadingBGM_InReplay = function()
  logerror("UECall_ForceCloseLoadingBGM_InReplay ")
  Module.GCloudSDK:CloseLoadingBackground()
  Facade.SoundManager:StopAllMusicForce(500)
end

-- Original source @DFMMain.lua, lines 610-613.
-- First live path: PRIMARY._G[string:UECall_ReplayForceMountPaks]
DFMMain.UECall_ReplayForceMountPaks = function()
  logerror(" UECall_ReplayForceMountPaks ")
  __cmdtomountpaks()
end

-- Original source @DFMMain.lua, lines 615-627.
-- First live path: PRIMARY._G[string:UECall_LoginToReplayGame]
DFMMain.UECall_LoginToReplayGame = function()
  logwarning("UECall_LoginToReplayGame: begin, sending flowEvtLoginToReplayGame to GameFlowGraph")
  local GameFlowGraph = import("GameFlowGraph")
  GameFlowGraph.OnLuaGameFlowEvent(GetGameInstance(), "Login", "flowEvtLoginToReplayGame", "")
  local GPGameLoadingManager = import("GPGameLoadingManager").GetGPGameLoadingManager(GetGameInstance())
  if GPGameLoadingManager then
    GPGameLoadingManager:LoadingToReplay("Loading2Replay")
  else
    logerror("UECall_LoginToReplayGame: GPGameLoadingManager is nil, cannot start Loading!")
  end
end

-- Original source @DFMMain.lua, lines 629-640.
-- First live path: PRIMARY._G[string:UECall_InitLuaModuleForReplay]
DFMMain.UECall_InitLuaModuleForReplay = function()
  logwarning("UECall_InitLuaModuleForReplay: init modules for replay world")
  if not Facade.ModuleManager:IsModuleValid("HUDToolBar") then
    trycall(Facade.ModuleManager.InitModule, Facade.ModuleManager, "HUDToolBar")
  end
  if not Facade.ModuleManager:IsModuleValid("Hero") then
    trycall(Facade.ModuleManager.InitModule, Facade.ModuleManager, "Hero")
  end
  if not Facade.ModuleManager:IsModuleValid("RoleInfo") then
    trycall(Facade.ModuleManager.InitModule, Facade.ModuleManager, "RoleInfo")
  end
end

-- Original source @DFMMain.lua, lines 645-678.
-- First live path: PRIMARY._G[string:UECall_ShowExitToLoginPanel]
DFMMain.UECall_ShowExitToLoginPanel = function(ShowTips)
  if IsConsole() then
    local function CancelFunc()
      logerror("UECall_ShowExitToLoginPanel execute Function")
      
      if Facade.ModuleManager:IsModuleValid("Login") then
        Module.Login:BackToLogin(true)
      end
    end
    
    EntranceFlow.InitCommonUIModules()
    Module.CommonTips:ShowConfirmWindowWithSingleBtnAlwaysCallback(Module.CommonTips.Config.Loc.ConnectNotLinkBackToLogin, CancelFunc, NSLOCTEXT("GlobalText", "Lua_Proto_BackToLogin", "返回登录"))
    if IsPS5Family() then
      local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
      local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetWorld())
      DFMOnlineIdentityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.RealtimeMultiplay, false)
    end
  else
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(ShowTips, function()
      Module.InGame.Config.flowEvtReturnToLobby:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
    end, NSLOCTEXT("GlobalText", "LuaLocText_HotUpdate_OK", "确认"))
  end
end

-- Original source @DFMMain.lua, lines 680-688.
-- First live path: PRIMARY._G[string:UECall_CallImGuiPanel]
DFMMain.UECall_CallImGuiPanel = function(funcName, ...)
  if not Facade.ModuleManager:IsModuleValid("ImGuiPanel") then
    trycall(Facade.ModuleManager.InitModule, Facade.ModuleManager, "ImGuiPanel", false, true)
  end
  if not Facade.ModuleManager:IsModuleValid("ImGuiPanel") then
    return
  end
  return Facade.ModuleManager:CallModuleFunction("ImGuiPanel", funcName, ...)
end

-- Original source @DFMMain.lua, lines 690-692.
-- First live path: PRIMARY._G[string:UECall_IsCrossPlat]
DFMMain.UECall_IsCrossPlat = function()
  return Server.AccountServer:IsCrossPlat()
end

-- Original source @DFMMain.lua, lines 694-699.
-- First live path: PRIMARY._G[string:UECall_ExitToLogin]
DFMMain.UECall_ExitToLogin = function()
  local DFMGameLoadingManager = import("DFMGameLoadingManager").GetGameLoadingManager(GetGameInstance())
  if DFMGameLoadingManager then
    DFMGameLoadingManager:BroadcastLoadingFailed2Login()
  end
end

-- Original source @DFMMain.lua, lines 701-775.
-- First live path: PRIMARY._G[string:UECall_ShowReconnectPanel]
DFMMain.UECall_ShowReconnectPanel = function()
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if gameState and gameState.CheckInReplayWorld ~= nil and gameState:CheckInReplayWorld() then
    logwarning("[joeyinghe] Do not check reconnect in replay world")
    return
  end

  local function ConfirmFunc()
    logerror("UECall_ShowReconnectPanel confirm reconnect ")
    local reconnectSubSystem = UE.SeamlessReconnectSubSystem.Get(GetWorld())
    if isvalid(reconnectSubSystem) then
      UE.DFMIrisEnterSeamlessGameplayHelper.SetClientSeamlessTravelEnable(GetWorld(), true)
      reconnectSubSystem:ReStartReconnect()
    end
    Server.MatchServer.lastReconnectPanelConfirmTime = TimeUtil.GetCurrentTimeMillis()
    logerror("UECall_ShowReconnectPanel start lobby reconnect")
    Facade.ProtoManager:ReplaceConnectedEvents()
    Facade.ProtoManager:StartReconnectingNtf()
  end

  if IsConsole() then
    local function CancelFunc()
      logerror("UECall_ShowReconnectPanel cancel reconnect ")
      
      if Facade.ModuleManager:IsModuleValid("Login") then
        Module.Login:BackToLogin(true)
      end
    end
    
    Module.CommonTips:ShowConfirmWindowWithSingleBtnAlwaysCallback(Module.CommonTips.Config.Loc.ConnectNotLinkBackToLogin, CancelFunc, NSLOCTEXT("GlobalText", "Lua_Proto_BackToLogin", "返回登录"))
    if IsPS5Family() then
      local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
      local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetWorld())
      DFMOnlineIdentityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.RealtimeMultiplay, false)
    end
  else
    local function CancelFunc()
      logerror("UECall_ShowReconnectPanel cancel reconnect ")
      
      Module.Login:BackToLogin(true)
    end
    
    Module.GCloudSDK:ShowCommonTip(NSLOCTEXT("GlobalText", "Lua_Reconnect_ReconnectPanel", "网络中断, 是否尝试重新连接"), NSLOCTEXT("GlobalText", "Lua_Reconnect_ReconnectPanel_Retry", "重新连接"), NSLOCTEXT("GlobalText", "Lua_Proto_BackToLogin", "返回登录"), false, ConfirmFunc, CancelFunc, true, false)
  end

  local function f()
    local bServerInGame = Server.AccountServer:IsPlayerInGame()
    logerror("UECall_ShowReconnectPanel bServerInGame = ", bServerInGame)
    local curFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if bServerInGame == false and (curFlow == EGameFlowStageType.Game or curFlow == EGameFlowStageType.GameSettlement) then
      local function ConfirmFunc()
        Module.InGame.Config.flowEvtReturnToLobby:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
        
        logwarning("UECall_ShowReconnectPanel 对局结束，返回大厅")
      end
      
      Module.GCloudSDK:ShowCommonTip(NSLOCTEXT("GlobalText", "Lua_Reconnect_GameFinished", "对局已结束"), NSLOCTEXT("GlobalText", "Lua_Reconnect_GameFinishedComfirm", "确认"), nil, true, ConfirmFunc, nil, true, false)
    end
  end

  logerror("UECall_ShowReconnectPanel getstateInfo now")
  local param = {bNeedResendAfterReconnected = true}
  Server.AccountServer:GetStateInfo(f, param)
end

-- Original source @DFMMain.lua, lines 777-809.
-- First live path: PRIMARY._G[string:UECall_SeamlessInGameReturnToLobby]
DFMMain.UECall_SeamlessInGameReturnToLobby = function()
  logerror("UECall_SeamlessInGameReturnToLobby()!!!!!")
  Timer.DelayCall(0.01, function()
    logerror("UECall_SeamlessInGameReturnToLobby() Delay Invoke Return To Lobby!")
    Module.InGame.Config.flowEvtReturnToLobby:Invoke("", GGameLevelUrl.Hall, "Loading2Lobby", EGPLoadingDestination.EGPLD_MainHall)
  end)
  local UDFMIrisEnterSubsystem = import("DFMIrisEnterSubsystem")
  local DFMIrisEnterSubsystem = UDFMIrisEnterSubsystem.Get(GetWorld())
  if DFMIrisEnterSubsystem then
    DFMIrisEnterSubsystem:HideHUD("SeamlessMediaView")
    logerror("DFMIrisEnterSubsystem:HideHUD: SeamlessMediaView")
  end
  local USeamlessReconnectSubSystem = import("SeamlessReconnectSubSystem")
  local SeamlessReconnectSubSystem = USeamlessReconnectSubSystem.Get(GetGameInstance())
  if SeamlessReconnectSubSystem then
    logwarning("Stop Listen Net Disconnect!")
    SeamlessReconnectSubSystem:StopListenNetDisconnect()
  end
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow == EGameFlowStageType.LobbyToGame then
    if DFMIrisEnterSubsystem and DFMIrisEnterSubsystem.OnLobbyToGameTimeout then
      logwarning("UECall_SeamlessInGameReturnToLobby Invoke OnGameSeamlessLoadingTimeout!")
      DFMIrisEnterSubsystem:OnLobbyToGameTimeout()
    end
  else
    logwarning("Skip DFMIrisEnterSubsystem:OnLobbyToGameTimeout()!!!")
  end
end

-- Original source @DFMMain.lua, lines 811-830.
-- First live path: PRIMARY._G[string:UECall_SeamlessTravelFailed2Loading]
DFMMain.UECall_SeamlessTravelFailed2Loading = function()
  if not Server.MatchServer then
    logerror("UECall_SeamlessTravelFailed2Loading MatchServerInvalid == false")
    return
  end
  if Server.MatchServer and not Server.MatchServer:IsReceivedPlayerJoinMatch() then
    logerror("UECall_SeamlessTravelFailed2Loading IsReceivedPlayerJoinMatch == false, Force Close seamlessTravel")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Game.ForceSetSeamlessType 2", nil)
    return
  end
  local UDFMGameLoadingManager = import("DFMGameLoadingManager").GetGameLoadingManager(GetWorld())
  UDFMGameLoadingManager:BroadcastSeamlessTravelFailed2Loading()
  if Server.MatchServer and UDFMGameLoadingManager:EnableNewDFLoading() then
    Server.MatchServer:DoStartMatchAgainAfterSeamlessFailed2LoadingIntoGame()
  end
end

-- Original source @DFMMain.lua, lines 832-834.
-- First live path: PRIMARY._G[string:UECall_SeamlessTeleportBackSafeHouse]
DFMMain.UECall_SeamlessTeleportBackSafeHouse = function()
  Module.IrisSafeHouse:SeamlessFailReturn2SafeHouse()
end

-- Original source @DFMMain.lua, lines 841-849.
-- First live path: PRIMARY._G[string:OnAsyncLoadingFlush]
DFMMain.OnAsyncLoadingFlush = function(traceBack, bSyncLoadFromLua)
  local showMessage
  if bSyncLoadFromLua then
    showMessage = "AsyncLoadingFlush happens in Lua.\n" .. debug.traceback()
  else
    showMessage = "AsyncLoadingFlush happens in Cpp.\n" .. traceBack
  end
  LuaGlobalEvents.evtAsyncLoadingFlush:Invoke(showMessage)
end

-- Original source @DFMMain.lua, lines 856-858.
-- First live path: PRIMARY._G[string:debug][string:traceback]
DFMMain.debug_traceback = function(thread, message, level)
  return string.format("%s -- %s", message, "notraceback(in shipping)")
end

-- Original source @DFMMain.lua, lines 860-867.
-- First live path: PRIMARY._G[string:ToggleLuaDebugTraceback]
DFMMain.ToggleLuaDebugTraceback = function(bToggle)
  loginfo("ToggleLuaDebugTraceback", bToggle)
  if bToggle then
    debug.traceback = debug.traceback_lite
  else
    debug.traceback = EmptyDebugTraceback
  end
end

-- Original source @DFMMain.lua, lines 869-871.
-- First live path: PRIMARY._G[string:CallDebugTraceBack]
DFMMain.CallDebugTraceBack = function(thread, message, level)
  return debug.traceback(thread, message, level)
end

-- Original source @DFMMain.lua, lines 894-956.
-- First live path: PRIMARY._G[string:TestBench_TracebackPerformance]
DFMMain.TestBench_TracebackPerformance = function(iterations)
  iterations = iterations or 1000
  local getPlatformTimeSecond = _ENV.getPlatformTimeSecond
  local traceback = OldDebugTraceback
  local traceback_lite = debug.traceback_lite
  for i = 1, 10 do
    traceback()
    traceback_lite()
  end
  local startTime1 = getPlatformTimeSecond()
  for i = 1, iterations do
    traceback()
  end
  local endTime1 = getPlatformTimeSecond()
  local tracebackCost = (endTime1 - startTime1) * 1000
  local startTime2 = getPlatformTimeSecond()
  for i = 1, iterations do
    traceback_lite()
  end
  local endTime2 = getPlatformTimeSecond()
  local liteCost = (endTime2 - startTime2) * 1000
  local sampleOriginal = traceback("sample")
  local sampleLite = traceback_lite("sample")
  local speedup = tracebackCost / liteCost
  loginfo("========== TestBench: traceback Performance ==========")
  loginfo(string.format("Iterations: %d", iterations))
  loginfo(string.format("debug.traceback      cost: %.4f ms (avg: %.6f ms)", tracebackCost, tracebackCost / iterations))
  loginfo(string.format("debug.traceback_lite cost: %.4f ms (avg: %.6f ms)", liteCost, liteCost / iterations))
  loginfo(string.format("Speedup: %.2fx", speedup))
  loginfo("---------- Sample Output: debug.traceback ----------")
  loginfo(sampleOriginal)
  loginfo("---------- Sample Output: debug.traceback_lite ----------")
  loginfo(sampleLite)
  loginfo("========== TestBench End ==========")
end

-- Original source @DFMMain.lua, lines 961-964.
-- First live path: PRIMARY._G[string:EnableLuaPerformanceMode]
DFMMain.EnableLuaPerformanceMode = function(bEnabled)
  local luaPerfTool = require("DFM.YxFramework.Plugin.Performance.LuaPerfTool")
  luaPerfTool.EnablePerfMode(bEnabled)
end

-- Original source @DFMMain.lua, lines 970-973.
-- First live path: PRIMARY._G[string:UECall_LuaWeaponMain]
DFMMain.UECall_LuaWeaponMain = function()
  local LuaWeaponMain = require("DFM.Business.Module.WeaponGameplayModule.LuaWeaponMain")
  LuaWeaponMain.LuaWeaponMain()
end

-- Original source @DFMMain.lua, lines 978-980.
-- First live path: PRIMARY._G[string:UECall_ClearVersionFiles]
DFMMain.UECall_ClearVersionFiles = function()
  VersionUtil.ClearFiles()
end

-- Original source @DFMMain.lua, lines 985-992.
-- First live path: PRIMARY._G[string:UECall_CancelMatching]
DFMMain.UECall_CancelMatching = function()
  if IsXboxSeries() and rawget(Server, "MatchServer") and rawget(Server, "TeamServer") and Server.MatchServer:GetIsMatching() then
    Server.TeamServer:SendCancelMatching()
    loginfo("Cancel Matching when suspend game in XSX.")
  end
end

-- Original source @DFMMain.lua, lines 996-999.
-- First live path: PRIMARY._G[string:UECall_ReportGameLaunchStep]
DFMMain.UECall_ReportGameLaunchStep = function(gameLaunchStepName, gopenid, isSuccess, msg)
  local GameLaunchReportTool = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.GameLaunchReportTool")
  GameLaunchReportTool.ReportGameLaunchStep(gameLaunchStepName, gopenid, isSuccess, msg)
end

return DFMMain
