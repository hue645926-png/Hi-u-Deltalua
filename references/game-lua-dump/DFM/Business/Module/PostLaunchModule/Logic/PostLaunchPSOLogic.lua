-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic
-- Debug sources: @PostLaunchPSOLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PostLaunchPSOLogic = {}

-- Original source @PostLaunchPSOLogic.lua, lines 22-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:GetLastGPUDriverVersion].<upvalue:log>
PostLaunchPSOLogic.GetLastGPUDriverVersion = function(...)
  loginfo("[PostLaunchPSOLogic] ", ...)
end

-- Original source @PostLaunchPSOLogic.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:ShouldPrecompileAll].<upvalue:logalways>
PostLaunchPSOLogic.ShouldPrecompileAll = function(...)
  if VersionUtil.IsShipping() then
    logerror("[PostLaunchPSOLogic] NOT error :", ...)
  else
    log(...)
  end
end

-- Original source @PostLaunchPSOLogic.lua, lines 46-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:InitDebug]
PostLaunchPSOLogic.InitDebug = function(DebugLogic)
  if DebugLogic then
    debugDummyPSO = DebugLogic.debugDummyPSO
    debugForcePSO = DebugLogic.debugForcePSO
    debugIsNetbarChannel = DebugLogic.debugIsNetbarChannel
    debugIsLaunched = DebugLogic.debugIsLaunched
    if debugDummyPSO then
      UDFMPSOCacheSystem = require("DFM.Business.Module.PostLaunchModule.Logic.Debug.PostLaunchPSOSimulatorLogic")
    end
    if debugForcePSO then
      UGPGConfigUtils.SetString(Config.ItemPSO.section, Config.ItemPSO.key, "1.2.3.4", Config.ItemPSO.ini)
    end
    if debugIsLaunched ~= nil then
      UGPGConfigUtils.SetBool(Config.ItemIsLaunched.section, Config.ItemIsLaunched.key, debugIsLaunched, Config.ItemIsLaunched.ini)
    end
    log("UsingDebugEnv: debugDummyPSO, debugForcePSO, debugIsNetbarChannel, debugIsLaunched=", debugDummyPSO, debugForcePSO, debugIsNetbarChannel, debugIsLaunched)
  end
end

-- Original source @PostLaunchPSOLogic.lua, lines 73-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:ShouldPrecompileAll].<upvalue:Reporter>[string:_ReportToWeGame]
PostLaunchPSOLogic.ShouldPrecompileAll_ReportToWeGame = function(data)
  local info = UVideoSettingHelper.GetSystemInfoHD()
  data.OSVersion = info.OperatingSystemName
  data.CPUBrand = info.CPUBrand
  data.GPUBrand = info.GPUBrand
  data.Ram = info.Ram
  local bSuccess, bIsHDD = UHardwareParamHelper.CheckHardDriveType(nil)
  if bSuccess then
    data.HWDriveType = bIsHDD and "HDD" or "SSD"
  else
    data.HWDriveType = "Unknown"
  end
  data.DistributeID = _distributeID or 0
  data.ReportTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(TimeUtil.GetCurrentTime())
  logalways("WillReport:", table.dump(data))
  Module.SystemSetting.Field:SetPSOReportData(data)
end

-- Original source @PostLaunchPSOLogic.lua, lines 93-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:ShouldPrecompileAll].<upvalue:Reporter>[string:Init]
PostLaunchPSOLogic.ShouldPrecompileAll_Init = function(isInternetBar, isLaunched)
  Reporter.data.GPUDriverVersionInvalid = false
  Reporter.data.PSOVersionInvalid = false
  Reporter.data.PSOCacheFileInvalid = false
  Reporter.data.PSOLibrarySizeInKB = 0
  Reporter.data.DXCacheSizeInKB = 0
  Reporter.data.IsInternetBar = isInternetBar
  Reporter.data.FirstLaunch = not isLaunched
  Reporter.data.RHI = "D3D12"
  Reporter.data.PrecompilePSOInLaunch = false
  Reporter.data.GPUDriverVersion = ""
  Reporter.data.PrecompileHow = ""
end

-- Original source @PostLaunchPSOLogic.lua, lines 107-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:ShouldPrecompileAll].<upvalue:Reporter>[string:StartPrecompileAll]
PostLaunchPSOLogic.ShouldPrecompileAll_StartPrecompileAll = function()
  Reporter.data.PrecompilePSOInLaunch = true
  Reporter.data.start = TimeUtil.GetCurrentTime()
  Reporter.data.PrecompileCost = 0
end

-- Original source @PostLaunchPSOLogic.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:ShouldPrecompileAll].<upvalue:Reporter>[string:SkipPrecompileAll]
PostLaunchPSOLogic.ShouldPrecompileAll_SkipPrecompileAll = function()
  local data = Reporter.data
  data.PrecompileHow = "Skip"
  data.PrecompileCost = 0
  Reporter._ReportToWeGame(data)
end

-- Original source @PostLaunchPSOLogic.lua, lines 120-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:ShouldPrecompileAll].<upvalue:Reporter>[string:Finish]
PostLaunchPSOLogic.ShouldPrecompileAll_Finish = function()
  local data = Reporter.data
  local isBackground = UKismetSystemLibrary.GetConsoleVariableBoolValue("r.DFDFBackgroundPSOTask")
  if data.PrecompilePSOInLaunch and data.PrecompileHow ~= "Skip" then
    data.PrecompileHow = isBackground and "Background" or "Normal"
    data.PrecompileCost = TimeUtil.GetCurrentTime() - data.start
  else
    data.PrecompileCost = 0
  end
  Reporter._ReportToWeGame(data)
end

-- Original source @PostLaunchPSOLogic.lua, lines 133-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:Init]
PostLaunchPSOLogic.Init = function()
  local field = Module.PostLaunch.Field
  _isNetbarChannel = PostLaunchPSOLogic.IsInternetBar()
  local result, launched = UGPGConfigUtils.GetBool(Config.ItemIsLaunched.section, Config.ItemIsLaunched.key, nil, Config.ItemIsLaunched.ini)
  _isLaunched = result and launched
  logalways("Launched:" .. tostring(_isLaunched))
  Reporter.Init(_isNetbarChannel, _isLaunched)
  field:SetShouldPrecompileAll(PostLaunchPSOLogic.ShouldPrecompileAll())
  logalways("ShouldPrecompileAll:" .. tostring(field:GetShouldPrecompileAll()))
end

-- Original source @PostLaunchPSOLogic.lua, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:GetUDFMPSOCacheSystem]
PostLaunchPSOLogic.GetUDFMPSOCacheSystem = function()
  return UDFMPSOCacheSystem
end

-- Original source @PostLaunchPSOLogic.lua, lines 150-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:WillRunPSOTaskScheduler]
PostLaunchPSOLogic.WillRunPSOTaskScheduler = function()
  if IsConsole() then
    return false
  end
  local cVarResult = false
  local froceRunPSOTaskScheduler = false
  cVarResult, froceRunPSOTaskScheduler = UGPGConfigUtils.GetBool("PSOCache", "FroceRunPSOTaskScheduler", nil, "UserSystemSettingHD")
  local forceEnable = cVarResult and froceRunPSOTaskScheduler
  if not forceEnable then
    local allowRedirectorDXCache = UGPUserInterfaceUtil.FindConsoleVariable_Int32("pso.AllowRedirectorDXCache") > 0
    local enableRedirectorDXCache = 0 < UGPUserInterfaceUtil.FindConsoleVariable_Int32("pso.EnableRedirectorDXCache")
    local redirPSO = allowRedirectorDXCache and (string.find(command, "-redirectorpso") or enableRedirectorDXCache)
    if redirPSO then
      log("skip WillRunPSOTaskScheduler when redirectorpso is on")
      return false
    end
  end
  if UDFMPSOTaskScheduler.PSOTaskSchedulerDebug() then
    return true
  elseif _isNetbarChannel then
    return true
  end
  return false
end

-- Original source @PostLaunchPSOLogic.lua, lines 180-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:IsInternetBar]
PostLaunchPSOLogic.IsInternetBar = function()
  if _isNetbarChannel ~= nil then
    return _isNetbarChannel
  end
  if debugIsNetbarChannel then
    return true
  end
  if IsConsole() then
    return false
  end
  local distributeID = PostLaunchPSOLogic._GetDistributeID()
  for _, v in pairs(Config.WeGameDistributeID_InternetBar) do
    if distributeID == v then
      return true
    end
  end
  return false
end

-- Original source @PostLaunchPSOLogic.lua, lines 203-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:_GetDistributeID]
PostLaunchPSOLogic.GetDistributeID = function()
  if not _distributeID and UWeGameManager then
    local WeGameManager = UWeGameManager.Get(GetGameInstance())
    _distributeID = WeGameManager:GetDistributeID()
    logalways("IsInternetBar distributeID", _distributeID)
  end
  return _distributeID
end

-- Original source @PostLaunchPSOLogic.lua, lines 214-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:ShouldReducePrecompileBatchSize]
PostLaunchPSOLogic.ShouldReducePrecompileBatchSize = function()
  local UVideoSettingHelper = import("VideoSettingHelper")
  local systemInfo = UVideoSettingHelper.GetSystemInfoHD()
  local cpuVersion = systemInfo.CPUBrand
  if cpuVersion == nil or cpuVersion == "" then
    logwarning("Get CPU Version Failed!")
    return false
  end
  logerror("[CPU CPUBrand]", cpuVersion)
  if not string.find(cpuVersion, "Intel") then
    logerror("[CPU] not intel cpu, skip")
    return false
  end
  local splitList = string.split(cpuVersion, " ")
  local finded = false
  local cpuVersionDetail = ""
  for _, splitStr in pairs(splitList) do
    if string.find(splitStr, "i5") or string.find(splitStr, "i7") or string.find(splitStr, "i9") then
      cpuVersionDetail = splitStr
      finded = true
    end
  end
  if not finded then
    logerror("[CPU] Not found version detail!", cpuVersion)
    return false
  end
  logerror("[CPU Version]", cpuVersionDetail)
  if not string.find(cpuVersionDetail, "-") then
    return false
  end
  local versionSplitList = string.split(cpuVersionDetail, "-")
  local cpuGeneration = versionSplitList[2]:sub(1, 2)
  logerror("[CPU Generation]", cpuGeneration)
  if cpuGeneration ~= "13" and cpuGeneration ~= "14" then
    return false
  end
  return true
end

-- Original source @PostLaunchPSOLogic.lua, lines 265-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:PrecompileAll]
PostLaunchPSOLogic.PrecompileAll = function()
  local field = Module.PostLaunch.Field
  if field:GetShouldPrecompileAll() then
    CrashSightLogic.SetGameInfoData("PsoPrewarmInProgress", "True")
    CrashSightLogic.SetGameInfoData("PsoPrewarmThisLaunch", "True")
    PsoPrewarmHappened = true
    if PostLaunchPSOLogic.ShouldReducePrecompileBatchSize() then
      logalways("Reduce Intel 13 14 CPU BatchSize")
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ShaderPipelineCache.PrecompileBatchSize 75", nil)
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ShaderPipelineCache.PrecompileBatchTime 0", nil)
    end
    if PostLaunchPSOLogic.WillRunPSOTaskScheduler() and not UKismetSystemLibrary.GetConsoleVariableBoolValue("pso.WarmPSOWhenLoadMap") then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.DFRunPSOTaskScheduler 1", nil)
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.GPPSOTaskBatchGear 0 100 0", nil)
      logalways("InternetBar Run Task PSO Task Scheduler")
    end
    logalways("Report: PrecompileAll Start")
    Reporter.StartPrecompileAll()
    UDFMPSOCacheSystem.Get():PrecompileAll()
    field:SetPSOPrecompileState(UDFMPSOCacheSystem.Get():GetPrecompileState())
  else
    UDFMPSOCacheSystem.Get():ResumePSOBatching()
  end
end

-- Original source @PostLaunchPSOLogic.lua, lines 296-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:GetGPUDriverVersion]
PostLaunchPSOLogic.GetGPUDriverVersion = function()
  local GPUDriverVersion = UVideoSettingHelper.GetGPUDriverVersionHD("")
  local GPUDriverVersionStruct = UVideoSettingHelper.ParseGPUDriverHD(GPUDriverVersion)
  if GPUDriverVersionStruct.WDDM ~= 0 or GPUDriverVersionStruct.DX ~= 0 or GPUDriverVersionStruct.Base ~= 0 or GPUDriverVersionStruct.Build ~= 0 then
    return string.trim(GPUDriverVersion)
  end
  return ""
end

-- Original source @PostLaunchPSOLogic.lua, lines 305-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:GetLastGPUDriverVersion]
PostLaunchPSOLogic.GetLastGPUDriverVersion__L305_317 = function()
  local LastGPUDriverVersion = ""
  local result = false
  result, LastGPUDriverVersion = UGPGConfigUtils.GetString(Config.ItemGPUDriverVersion.section, Config.ItemGPUDriverVersion.key, nil, Config.ItemGPUDriverVersion.ini)
  log(Config.ItemGPUDriverVersion.key .. " " .. tostring(result) .. " " .. LastGPUDriverVersion)
  if LastGPUDriverVersion ~= "" then
    local GPUDriverVersionStruct = UVideoSettingHelper.ParseGPUDriverHD(LastGPUDriverVersion)
    if GPUDriverVersionStruct.WDDM ~= 0 or GPUDriverVersionStruct.DX ~= 0 or GPUDriverVersionStruct.Base ~= 0 or GPUDriverVersionStruct.Build ~= 0 then
      return string.trim(LastGPUDriverVersion)
    end
  end
  return ""
end

-- Original source @PostLaunchPSOLogic.lua, lines 319-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:ShouldPrecompileAll]
PostLaunchPSOLogic.ShouldPrecompileAll__L319_384 = function()
  local GPUDriverVersionInvalid = false
  local PSOVersionInvalid = false
  local PSOCacheFileInvalid = false
  local PSOLibrarySizeInKB = 0
  local DXCacheSizeInKB = 0
  local ShouldPrecompile = false
  if UDFMPSOCacheSystem.Get():ShouldPrecompileAll() then
    local field = Module.PostLaunch.Field
    _GPUDriverVersion = PostLaunchPSOLogic.GetGPUDriverVersion()
    if _GPUDriverVersion ~= "" then
      local LastGPUDriverVersion = PostLaunchPSOLogic.GetLastGPUDriverVersion()
      if LastGPUDriverVersion ~= "" then
        if LastGPUDriverVersion ~= _GPUDriverVersion then
          logalways("ShouldPrecompileAll because GPU version changed", LastGPUDriverVersion, _GPUDriverVersion)
          GPUDriverVersionInvalid = true
        end
        _GPUDriverVersion = ""
      end
    end
    local PSODone = "0.0.0.0"
    local result = false
    result, PSODone = UGPGConfigUtils.GetString(Config.ItemPSO.section, Config.ItemPSO.key, nil, Config.ItemPSO.ini)
    logalways(Config.ItemPSO.key .. " " .. tostring(result) .. " " .. PSODone)
    PSOVersionInvalid = not result or PSODone ~= build_version
    if PSOVersionInvalid then
      logalways("ShouldPrecompileAll because PSO version invalid")
    end
    PSOLibrarySizeInKB = UDFMPSOCacheSystem.Get():GetPSOLibrarySize()
    DXCacheSizeInKB = UDFMPSOCacheSystem.Get():GetDXCacheSize()
    PSOCacheFileInvalid = not UDFMPSOCacheSystem.Get():PSOCacheFileValid()
    if PSOCacheFileInvalid then
      logalways("ShouldPrecompileAll because PSO cache file invalid")
    end
    ShouldPrecompile = GPUDriverVersionInvalid or PSOVersionInvalid or PSOCacheFileInvalid
    logalways("ShouldPrecompileAll _isNetbarChannel _isLaunched UDFMPSOCacheSystem.Get():IsPSOCacheRedirected()", _isNetbarChannel, _isLaunched, UDFMPSOCacheSystem.Get():IsPSOCacheRedirected())
    if not ShouldPrecompile and _isNetbarChannel and not _isLaunched and UDFMPSOCacheSystem.Get():IsPSOCacheRedirected() then
      logalways("Report: Skip PSO Precompile")
      Reporter.SkipPrecompileAll()
    end
  else
    Reporter.data.RHI = "D3D11"
  end
  Reporter.data.GPUDriverVersionInvalid = GPUDriverVersionInvalid
  Reporter.data.PSOVersionInvalid = PSOVersionInvalid
  Reporter.data.PSOCacheFileInvalid = PSOCacheFileInvalid
  Reporter.data.PSOLibrarySizeInKB = PSOLibrarySizeInKB
  Reporter.data.DXCacheSizeInKB = DXCacheSizeInKB
  Reporter.data.GPUDriverVersion = PostLaunchPSOLogic.GetGPUDriverVersion()
  return ShouldPrecompile
end

-- Original source @PostLaunchPSOLogic.lua, lines 386-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.Logic.PostLaunchPSOLogic][string:Complete]
PostLaunchPSOLogic.Complete = function(self)
  local field = Module.PostLaunch.Field
  local bBackgroundPSORunning = false
  local taskScheduler = UDFMPSOCacheSystem.Get():GetTaskScheduler()
  if taskScheduler and taskScheduler:IsRunning() then
    bBackgroundPSORunning = UDFMPSOTaskScheduler.BackgoundPSOTask()
  end
  if bBackgroundPSORunning then
    if field:GetShouldPrecompileAll() then
      taskScheduler:AddPendingFinishedIniMark(Config.ItemPSO.section, Config.ItemPSO.key, build_version, Config.ItemPSO.ini)
    end
    if _GPUDriverVersion ~= "" then
      taskScheduler:AddPendingFinishedIniMark(Config.ItemGPUDriverVersion.section, Config.ItemGPUDriverVersion.key, _GPUDriverVersion, Config.ItemGPUDriverVersion.ini)
    end
  else
    if not Config.NotWaitPSO and field:GetShouldPrecompileAll() then
      UGPGConfigUtils.SetString(Config.ItemPSO.section, Config.ItemPSO.key, build_version, Config.ItemPSO.ini)
      logalways(Config.ItemPSO.key .. " set " .. build_version)
    end
    if not Config.NotWaitPSO and _GPUDriverVersion ~= "" then
      UGPGConfigUtils.SetString(Config.ItemGPUDriverVersion.section, Config.ItemGPUDriverVersion.key, _GPUDriverVersion, Config.ItemGPUDriverVersion.ini)
      logalways(Config.ItemGPUDriverVersion.key .. " set " .. _GPUDriverVersion)
    end
  end
  logalways("Report: Finish PSO Precompile")
  Reporter.Finish()
  if _isNetbarChannel then
    UGPGConfigUtils.SetBool(Config.ItemIsLaunched.section, Config.ItemIsLaunched.key, true, Config.ItemIsLaunched.ini)
  end
  GameLaunchReportTool.ReportGameLaunchStep(LogAnalysisTool.EGameLaunchOutOfLoginStepName.PostLaunch_Setting_PSODone, "", true, "")
  field:ResetFinishedStages()
  if PsoPrewarmHappened then
    CrashSightLogic.SetGameInfoData("PsoPrewarmInProgress", "False")
    CrashSightLogic.SetGameInfoData("PsoPrewarmFinishTime", os.date("%Y-%m-%d %H:%M:%S", os.time()))
    local UDFMGameGPMManager = import("DFMGameGPMManager").GetDFMGameGPMManager()
    UDFMGameGPMManager:OnPrecompileAllPSOFinish()
  end
  if taskScheduler and UKismetSystemLibrary.GetConsoleVariableBoolValue("pso.WarmPSOWhenLoadMap") and not IsConsole() then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.DFRunPSOTaskScheduler 1", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.GPPSOTaskBatchGear 0 75 0", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.DFDFBackgroundPSOTask 1", nil)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "DFMPSO.EnablePrecompileAllQuality 0", nil)
    taskScheduler:Init()
    taskScheduler:AutoSchedule(true)
    logalways("WarmPSOWhenLoadMap Run Task PSO Task Scheduler")
  end
end

return PostLaunchPSOLogic
