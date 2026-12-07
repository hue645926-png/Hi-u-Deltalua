-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreloadModule.PreloadLogic
-- Debug sources: @PreloadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreloadLogic = {}

-- Original source @PreloadLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:FinishPreload].<upvalue:log>
PreloadLogic.FinishPreload = function(...)
  loginfo("[PreloadLogic]", ...)
end

-- Original source @PreloadLogic.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadSpecificPathScripts].<upvalue:fPreloadScriptInternal>.<upvalue:sublog>
PreloadLogic.PreloadSpecificPathScripts = function(...)
  loginfo("[PreloadLogic]    ", ...)
end

-- Original source @PreloadLogic.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:FinishPreload].<upvalue:getSelfField>
PreloadLogic.FinishPreload__L28_30 = function()
  return Module.Preload.Field
end

-- Original source @PreloadLogic.lua, lines 53-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:OnGameFlowChangeLeave].<upvalue:fCheckTaskMatchCondition>
PreloadLogic.OnGameFlowChangeLeave = function(task, gameFlowType, bForce)
  if bForce then
    return true
  end
  if task.gameFlowType == gameFlowType and (not task.fExtraCondition or task.fExtraCondition()) then
    return true
  end
  return false
end

-- Original source @PreloadLogic.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadSpecificPathScripts].<upvalue:fRecursiveGetUIScript>.<upvalue:fScriptHasLoaded>
PreloadLogic.PreloadSpecificPathScripts__L65_67 = function(path)
  return package.loaded[path] ~= nil
end

-- Original source @PreloadLogic.lua, lines 69-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadSpecificPathScripts].<upvalue:fPreloadScriptInternal>
PreloadLogic.PreloadSpecificPathScripts__L69_73 = function(path)
  sublog(string.format("Preload Script: %s", path))
  trycall(require, path)
end

-- Original source @PreloadLogic.lua, lines 75-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadSpecificPathScripts].<upvalue:fRecursiveGetUIScript>
PreloadLogic.PreloadSpecificPathScripts__L75_90 = function(uiNavID, list)
  local uiSetting = UITable[uiNavID]
  if uiSetting then
    local path = uiSetting.LuaPath
    if not string.isempty(path) and not fScriptHasLoaded(path) then
      table.insert(list, path)
    end
    if uiSetting.SubUIs then
      for _, subUIId in ipairs(uiSetting.SubUIs) do
        fRecursiveGetUIScript(subUIId, list)
      end
    end
  end
end

-- Original source @PreloadLogic.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:ForceAllPreloads]
PreloadLogic.ForceAllPreloads = function()
  PreloadLogic.DefaultPreload()
  PreloadLogic.OnGameFlowChangeEnter(EGameFlowStageType.None, true)
end

-- Original source @PreloadLogic.lua, lines 97-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:ForcePreload]
PreloadLogic.ForcePreload = function(gameflowType)
  PreloadLogic.DefaultPreload()
  PreloadLogic.OnGameFlowChangeEnter(gameflowType, false)
end

-- Original source @PreloadLogic.lua, lines 102-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:OnGameFlowChangeEnter]
PreloadLogic.OnGameFlowChangeEnter = function(gameFlowType, bForce)
  local allPreloadTasks = getSelfField():GetAllPreloadTasks()
  local done = {}
  local gameMode = InGameController:Get():GetGamePlayerMode() or -1
  local matchGameMode = fGetMatchGameMode()
  log(string.format("PreloadLogic.OnGameFlowChangeEnter GameFlow=%d GameMode=%d, MatchGameMode=%d", gameFlowType, gameMode, matchGameMode))
  if gameFlowType == EGameFlowStageType.Game then
    PreloadLogic.MarkGameWarmupComplete(false)
  end
  for id, task in pairs(allPreloadTasks) do
    if fCheckTaskMatchCondition(task, gameFlowType, bForce) then
      local start = os.clock()
      if task.bAsync then
        task._start = start
      end
      log(string.format("Preload task start [%s], bAsync = %s", task.name, task.bAsync), start)
      getSelfField().currentProcessingTasks[task.id] = true
      task.fTask(task)
      if not task.bAsync then
        getSelfField().currentProcessingTasks[task.id] = nil
        table.insert(done, task.id)
        local stop = os.clock()
        log(string.format("Preload task end immediately [%s], cost %f ms, bAsync = %s", task.name, (stop - start) * 1000, task.bAsync))
      end
    else
      log(string.format("Dont preload task [%s], condition not match", task.name))
    end
  end
  PreloadLogic.CheckAllTaskFinished()
end

-- Original source @PreloadLogic.lua, lines 146-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:OnGameFlowChangeLeave]
PreloadLogic.OnGameFlowChangeLeave__L146_154 = function(gameFlowType, bForce)
  local allUnloadTasks = getSelfField():GetAllUnloadTasks()
  for id, task in pairs(allUnloadTasks) do
    if fCheckTaskMatchCondition(task, gameFlowType, bForce) then
      log(string.format("Unload task start [%s]", task.name))
      task.fTask(task)
    end
  end
end

-- Original source @PreloadLogic.lua, lines 157-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:NotifyAsyncTaskDone]
PreloadLogic.NotifyAsyncTaskDone = function(task)
  if task.bAsync then
    local subTaskCount, subTaskTotal = task.subTaskCount, task.subTaskTotal
    local bFinished = true
    if subTaskCount and subTaskTotal then
      subTaskCount = subTaskCount + 1
      task.subTaskCount = subTaskCount
      log(string.format("Preload task end [%s], sub task progress = [%d/%d]", task.name, subTaskCount, subTaskTotal))
      if subTaskCount == subTaskTotal then
        subTaskCount = 0
      else
        bFinished = false
      end
    end
    if bFinished then
      getSelfField().currentProcessingTasks[task.id] = nil
      local stop = os.clock()
      if task._start then
        log(string.format("Preload task end [%s], cost %f ms, bAsync = %s", task.name, (stop - task._start) * 1000, task.bAsync))
      else
        log(string.format("Preload task end [%s], no start time, bAsync = %s", task.name, task.bAsync))
      end
      PreloadLogic.CheckAllTaskFinished()
    end
  end
end

-- Original source @PreloadLogic.lua, lines 189-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:CheckAllTaskFinished]
PreloadLogic.CheckAllTaskFinished = function()
  if table.isempty(getSelfField().currentProcessingTasks) then
    log("NotifyAsyncTaskDone all task finished.")
    local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if currentGameFlow == EGameFlowStageType.Game then
      PreloadLogic.MarkGameWarmupComplete(true)
    end
  end
end

-- Original source @PreloadLogic.lua, lines 200-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:MarkGameWarmupComplete]
PreloadLogic.MarkGameWarmupComplete = function(bComplete)
  local command = string.format("Slate.WarmupComplete %d", bComplete and 1 or 0)
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), command, nil)
end

-- Original source @PreloadLogic.lua, lines 209-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:RegisterPreloadTask_UI]
PreloadLogic.RegisterPreloadTask_UI = function(uiName, preloadType, gameFlowType, fExtraCondition, fOnLoadFinCallback, caller)
  if preloadType == PreloadConfig.EUIPreloadType.None then
    safecall(fOnLoadFinCallback, caller, uiName, false)
    return false
  elseif preloadType == PreloadConfig.EUIPreloadType.ScriptOnly then
    PreloadLogic._PreloadUI_ScriptOnly(uiName, gameFlowType, fExtraCondition, fOnLoadFinCallback, caller)
    return true
  elseif preloadType == PreloadConfig.EUIPreloadType.ScriptAndResource then
    PreloadLogic._PreloadUI_ScriptAndResource(uiName, gameFlowType, fExtraCondition, fOnLoadFinCallback, caller)
    return true
  elseif preloadType == PreloadConfig.EUIPreloadType.All then
    safecall(fOnLoadFinCallback, caller, uiName, false)
    return false
  else
    safecall(fOnLoadFinCallback, caller, uiName, false)
    return false
  end
end

-- Original source @PreloadLogic.lua, lines 228-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadUI_ScriptOnly]
PreloadLogic.PreloadUI_ScriptOnly = function(uiName, gameFlowType, fExtraCondition, fOnLoadFinCallback, caller)
  local function fPreloadUIScript(task)
    local uiNameID = rawget(UIName2ID, uiName)
    
    local taskInstance = task
    local list = {}
    fRecursiveGetUIScript(uiNameID, list)
    for _, path in ipairs(list) do
      fPreloadScriptInternal(path)
    end
    safecall(fOnLoadFinCallback, caller, uiName, true, taskInstance)
  end

  local taskName = string.format("PreloadUI ScriptOnly UIName = %s", uiName)
  PreloadTaskRegLogic.RegisterPreloadTask(taskName, gameFlowType, fPreloadUIScript, false, fExtraCondition)
end

-- Original source @PreloadLogic.lua, lines 247-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadUI_ScriptAndResource]
PreloadLogic.PreloadUI_ScriptAndResource = function(uiName, gameFlowType, fExtraCondition, fOnLoadFinCallback, caller)
  local taskInstance

  local function fLoadFinCallback()
    safecall(fOnLoadFinCallback, caller, uiName, true, taskInstance)
  end

  local function fPreloadUIScriptAndResource(task)
    local uiNameID = rawget(UIName2ID, uiName)
    taskInstance = task
    local list = {}
    fRecursiveGetUIScript(uiNameID, list)
    for _, path in ipairs(list) do
      fPreloadScriptInternal(path)
    end
    Facade.UIManager:PreloadPermanentUIAsset(uiNameID, fLoadFinCallback, caller)
  end

  local taskName = string.format("PreloadUI ScriptAndResource UIName = %s", uiName)
  PreloadTaskRegLogic.RegisterPreloadTask(taskName, gameFlowType, fPreloadUIScriptAndResource, true, fExtraCondition)
end

-- Original source @PreloadLogic.lua, lines 271-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadHUDScripts]
PreloadLogic.PreloadHUDScripts = function(hudName, gameFlowType, fExtraCondition)
  local function fPreloadUIScript(task)
    local hudName2ID = rawget(HUDName2ID, hudName)
    
    local hudTable = HUDTable[hudName2ID]
    local list = {}
    for _, id in ipairs(hudTable.HUDConfigIDs) do
      fRecursiveGetUIScript(id, list)
    end
    for _, path in ipairs(list) do
      fPreloadScriptInternal(path)
    end
  end

  local taskName = string.format("Preload HUD Scripts From HUDName = %s", hudName)
  PreloadTaskRegLogic.RegisterPreloadTask(taskName, gameFlowType, fPreloadUIScript, false, fExtraCondition)
end

-- Original source @PreloadLogic.lua, lines 291-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadModuleUIScripts]
PreloadLogic.PreloadModuleUIScripts = function(moduleName, gameFlowType, fExtraCondition)
  local function fPreloadUIScript(task)
    local moduleUIPrefix = string.format(ResourcePath.BUSINESS_MODULE, moduleName)
    
    local list = {}
    local moduleConfPath = string.format(ResourcePath.BUSINESS_MODULE_CONF, moduleName, moduleName)
    require(moduleConfPath)
    for id, uiConfig in pairs(UITable) do
      local luaPath = uiConfig.LuaPath
      if luaPath and string.starts_with(luaPath, moduleUIPrefix) then
        fRecursiveGetUIScript(id, list)
      end
    end
    for _, path in ipairs(list) do
      fPreloadScriptInternal(path)
    end
  end

  local taskName = string.format("Preload Module UI Scripts From ModuleName = %s", moduleName)
  PreloadTaskRegLogic.RegisterPreloadTask(taskName, gameFlowType, fPreloadUIScript, false, fExtraCondition)
end

-- Original source @PreloadLogic.lua, lines 316-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadSpecificPathScripts]
PreloadLogic.PreloadSpecificPathScripts__L316_334 = function(pathPrefix, gameFlowType, fExtraCondition)
  local function fPreloadUIScript(task)
    local list = {}
    
    for id, uiConfig in pairs(UITable) do
      local luaPath = uiConfig.LuaPath
      if luaPath and string.starts_with(luaPath, pathPrefix) then
        fRecursiveGetUIScript(id, list)
      end
    end
    for _, path in ipairs(list) do
      fPreloadScriptInternal(path)
    end
  end

  local taskName = string.format("Preload Scripts From Path Prefix = %s", pathPrefix)
  PreloadTaskRegLogic.RegisterPreloadTask(taskName, gameFlowType, fPreloadUIScript, false, fExtraCondition)
end

-- Original source @PreloadLogic.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_PreloadUI_All]
PreloadLogic.PreloadUI_All = function(self)
end

-- Original source @PreloadLogic.lua, lines 341-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:DefaultPreload]
PreloadLogic.DefaultPreload = function()
  if bRegister then
    return
  end
  bRegister = true
  log("Register DefaultPreload")
  PreloadLogic.DefaultPreload_Frontend()
  PreloadLogic.DefaultPreload_Game_Common()
  PreloadLogic.DefaultPreload_Game_SOL()
  PreloadLogic.DefaultPreload_Game_MP()
end

-- Original source @PreloadLogic.lua, lines 357-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:RegisterPreloadTask_CustomlizeSubUIList]
PreloadLogic.RegisterPreloadTask_CustomlizeSubUIList = function(eUIPreloadMode, gameFlowType, fExtraCondition)
  local uiPreloadConfig, subUIDynamicList
  if eUIPreloadMode == PreloadConfig.EUIPreloadMode.SOL then
    uiPreloadConfig = PreloadConfig.SOLUIs
    subUIDynamicList = PreloadConfig.MapName2DynamicSubUIs_SOL
  elseif eUIPreloadMode == PreloadConfig.EUIPreloadMode.MP then
    uiPreloadConfig = PreloadConfig.MPUIs
    subUIDynamicList = PreloadConfig.MapName2DynamicSubUIs_MP
  elseif eUIPreloadMode == PreloadConfig.EUIPreloadMode.Hall then
    uiPreloadConfig = PreloadConfig.HallUIs
    subUIDynamicList = PreloadConfig.MapName2DynamicSubUIs_Hall
  elseif eUIPreloadMode == PreloadConfig.EUIPreloadMode.SOLSettlement then
    uiPreloadConfig = PreloadConfig.SOLSettlementUIs
    subUIDynamicList = PreloadConfig.MapName2DynamicSubUIs_SOLSettlement
  end
  if uiPreloadConfig and subUIDynamicList then
    for _, preloadUICfg in ipairs(uiPreloadConfig) do
      local uiName = preloadUICfg.UIName
      
      local function fPreCustomlizeDynamicSubUITask(task)
        if subUIDynamicList and subUIDynamicList[uiName] then
          local UINavID = UIName2ID[uiName]
          if UINavID then
            local uiSettings = UITable[UINavID]
            if uiSettings.UILayer and uiSettings.UILayer == EUILayer.Sub then
              Facade.UIManager:UpdateDynamicSubUIIdListById(UINavID, subUIDynamicList[uiName])
            end
          end
        end
      end
      
      local taskName = string.format("PreloadUI fPreCustomlizeDynamicSubUITask UIName = %s", uiName)
      PreloadTaskRegLogic.RegisterPreloadTask(taskName, gameFlowType, fPreCustomlizeDynamicSubUITask, false, fExtraCondition)
    end
    logwarning("PreloadLogic.RegisterPreloadTask_CustomlizeSubUIList(eArmedForceMode, gameFlowType, fExtraCondition) succeed")
  else
    logwarning("PreloadLogic.RegisterPreloadTask_CustomlizeSubUIList(eArmedForceMode, gameFlowType, fExtraCondition) uiPreloadConfig or subUIDynamicList is nil")
  end
end

-- Original source @PreloadLogic.lua, lines 402-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:DefaultPreload_Frontend]
PreloadLogic.DefaultPreload_Frontend = function()
  PreloadLogic.RegisterPreloadTask_CustomlizeSubUIList(PreloadConfig.EUIPreloadMode.Hall, EGameFlowStageType.SafeHouse)
  PreloadLogic.RegisterPreloadTask_CustomlizeSubUIList(PreloadConfig.EUIPreloadMode.Hall, EGameFlowStageType.Lobby)
  PreloadLogic.RegisterPreloadTask_CustomlizeSubUIList(PreloadConfig.EUIPreloadMode.Hall, EGameFlowStageType.LobbySOLChallenge)
  for _, moduleName in ipairs(PreloadConfig.FrontEndModule) do
    PreloadLogic._PreloadModuleUIScripts(moduleName, EGameFlowStageType.SafeHouse)
    PreloadLogic._PreloadModuleUIScripts(moduleName, EGameFlowStageType.Lobby)
    PreloadLogic._PreloadModuleUIScripts(moduleName, EGameFlowStageType.LobbySOLChallenge)
  end
  PreCreateLogic.PreCreateUI_Frontend()
  local uiNameFinInfoList = {}

  local function fOnLoadFinCallback(uiName, bResult, task)
  end

  for _, preloadUICfg in ipairs(PreloadConfig.HallUIs) do
    local uiName = preloadUICfg.UIName
    table.insert(uiNameFinInfoList, {UIName = uiName, bResult = false})
  end
  for _, preloadUICfg in ipairs(PreloadConfig.HallUIs) do
    local uiName = preloadUICfg.UIName
    local preloadType = preloadUICfg.PreloadType or PreloadConfig.EUIPreloadType.ScriptOnly
    PreloadLogic.RegisterPreloadTask_UI(uiName, preloadType, EGameFlowStageType.SafeHouse, nil, fOnLoadFinCallback)
    PreloadLogic.RegisterPreloadTask_UI(uiName, preloadType, EGameFlowStageType.Lobby, nil, fOnLoadFinCallback)
    PreloadLogic.RegisterPreloadTask_UI(uiName, preloadType, EGameFlowStageType.LobbySOLChallenge, nil, fOnLoadFinCallback)
  end
end

-- Original source @PreloadLogic.lua, lines 455-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:DefaultPreload_Game_Common]
PreloadLogic.DefaultPreload_Game_Common = function()
  PreloadLogic._PreloadHUDScripts("BaseHUD", EGameFlowStageType.LobbyToGame)

  local function fPreloadCommonScripts(task)
    for _, path in ipairs(PreloadConfig.PreloadAssets.LuaScripts) do
      fPreloadScriptInternal(path)
    end
  end

  PreloadTaskRegLogic.RegisterPreloadTask("PreloadCommonScripts", EGameFlowStageType.LobbyToGame, fPreloadCommonScripts, false)
  PreloadLogic._PreloadModuleUIScripts("CommonUILibrary", EGameFlowStageType.LobbyToGame)
  PreloadLogic._PreloadModuleUIScripts("CommonWidget", EGameFlowStageType.LobbyToGame)
  PreloadLogic._PreloadModuleUIScripts("CommonTips", EGameFlowStageType.LobbyToGame)
  PreloadLogic._PreloadModuleUIScripts("Chat", EGameFlowStageType.LobbyToGame)
  PreloadLogic._PreloadSpecificPathScripts("DFM.Business.Module.HUDModule.UI.Vehicle", EGameFlowStageType.LobbyToGame)
  PreloadLogic._PreloadModuleUIScripts("SystemSetting", EGameFlowStageType.LobbyToGame)
end

-- Original source @PreloadLogic.lua, lines 482-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:DefaultPreload_Game_SOL]
PreloadLogic.DefaultPreload_Game_SOL = function()
  PreloadLogic._PreloadHUDScripts("SOL", EGameFlowStageType.LobbyToGame, fIsSOLOrIntro)
  PreloadLogic._PreloadModuleUIScripts("ItemDetail", EGameFlowStageType.LobbyToGame, fIsSOLOrIntro)

  local function fPreloadSOLScripts(task)
    for _, path in ipairs(PreloadConfig.PreloadAssets.SOLLuaScripts) do
      fPreloadScriptInternal(path)
    end
  end

  PreloadTaskRegLogic.RegisterPreloadTask("PreloadSOLScripts", EGameFlowStageType.LobbyToGame, fPreloadSOLScripts, false)
  PreloadLogic.RegisterPreloadTask_CustomlizeSubUIList(PreloadConfig.EUIPreloadMode.SOL, EGameFlowStageType.Game, fIsSOLOrIntro)
  PreCreateLogic.PreCreateUI_GameSOL()
  local uiNameFinInfoList = {}

  local function fOnLoadFinCallback(uiName, bResult, task)
  end

  for _, preloadUICfg in ipairs(PreloadConfig.SOLUIs) do
    local uiName = preloadUICfg.UIName
    table.insert(uiNameFinInfoList, {UIName = uiName, bResult = false})
  end
  for _, preloadUICfg in ipairs(PreloadConfig.SOLUIs) do
    local uiName = preloadUICfg.UIName
    local preloadType = preloadUICfg.PreloadType or PreloadConfig.EUIPreloadType.ScriptOnly
    PreloadLogic.RegisterPreloadTask_UI(uiName, preloadType, EGameFlowStageType.Game, fIsSOLOrIntro, fOnLoadFinCallback)
  end
  for _, preloadUICfg in ipairs(PreloadConfig.SOLSettlementUIs) do
    local uiName = preloadUICfg.UIName
    local preloadType = preloadUICfg.PreloadType or PreloadConfig.EUIPreloadType.ScriptOnly
    PreloadLogic.RegisterPreloadTask_UI(uiName, preloadType, EGameFlowStageType.GameSettlement, fIsSOLSettlement, fOnLoadFinCallback)
  end
end

-- Original source @PreloadLogic.lua, lines 543-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:DefaultPreload_Game_MP]
PreloadLogic.DefaultPreload_Game_MP = function()
  PreloadLogic._PreloadHUDScripts("Conquest", EGameFlowStageType.LobbyToGame, fIsBattleField)
  PreloadLogic._PreloadHUDScripts("Breakthrough", EGameFlowStageType.LobbyToGame, fIsBreakThrough)
  PreloadLogic._PreloadModuleUIScripts("ItemDetail", EGameFlowStageType.LobbyToGame, fIsMPMode)

  local function fPreloadMPScripts(task)
    for _, path in ipairs(PreloadConfig.PreloadAssets.MPLuaScripts) do
      fPreloadScriptInternal(path)
    end
  end

  PreloadTaskRegLogic.RegisterPreloadTask("PreloadMPScripts", EGameFlowStageType.LobbyToGame, fPreloadMPScripts, false)
  PreloadLogic.RegisterPreloadTask_CustomlizeSubUIList(PreloadConfig.EUIPreloadMode.MP, EGameFlowStageType.Game, fIsMPMode)
  for _, preloadUICfg in ipairs(PreloadConfig.MPUIs) do
    local uiName = preloadUICfg.UIName
    local preloadType = preloadUICfg.PreloadType or PreloadConfig.EUIPreloadType.ScriptOnly
    PreloadLogic.RegisterPreloadTask_UI(uiName, preloadType, EGameFlowStageType.Game, fIsMPMode)
  end
end

-- Original source @PreloadLogic.lua, lines 576-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:PreloadSync]
PreloadLogic.PreloadSync = function()
  PreloadLogic.FinishPreload()
end

-- Original source @PreloadLogic.lua, lines 580-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:StartPreload]
PreloadLogic.StartPreload = function(fCustomCallback)
  log("StartPreload")
  getSelfField():SetHasStart(true)
  getSelfField():SetCustomCallback(fCustomCallback)
  local UGameFlowDelegates = import("GameFlowDelegates")
  if not UGameFlowDelegates then
    return
  end
  local GameFlowDelegatesIns = UGameFlowDelegates.GetGameFlowDelegates(GetGameInstance())
  if not GameFlowDelegatesIns then
    return
  end
  local currGameFlow = GameFlowDelegatesIns:GetCurGameFlowStage()
  if currGameFlow ~= EGameFlowStageType.LaunchToLogin then
    return
  end
  Module.GCloudSDK:UpdateLoadingTips(Module.Preload.Config.Loc.PreloadResource)
  Module.GCloudSDK:UpdatePercent(0)
  if DataTableSystemManagerLite then
    DataTableSystemManagerLite.OnTableReadyDelegate:Add(PreloadLogic.OnProcessDatatableLoaded)
    DataTableSystemManagerLite.OnPreloadFinishDelegate:Add(PreloadLogic.OnPreloadFinished)
  end
end

-- Original source @PreloadLogic.lua, lines 614-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:OnProcessDatatableLoaded]
PreloadLogic.OnProcessDatatableLoaded = function(tableName, progress)
  Module.GCloudSDK:UpdatePercent(math.floor(progress * 100))
end

-- Original source @PreloadLogic.lua, lines 619-626.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:OnPreloadFinished]
PreloadLogic.OnPreloadFinished = function()
  log("OnPreloadFinished()")
  Module.GCloudSDK:UpdatePercent(100)
  if DataTableSystemManagerLite then
    DataTableSystemManagerLite.OnTableReadyDelegate:Remove(PreloadLogic.OnProcessDatatableLoaded)
    DataTableSystemManagerLite.OnPreloadFinishDelegate:Remove(PreloadLogic.OnPreloadFinished)
  end
end

-- Original source @PreloadLogic.lua, lines 628-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:FinishPreload]
PreloadLogic.FinishPreload__L628_638 = function()
  log("FinishPreload")
  getSelfField():SetPreloadDone(true)
  local fCustomCallback = getSelfField():GetCustomCallback()
  if fCustomCallback and type(fCustomCallback) == "function" then
    fCustomCallback()
  else
    PreloadConfig.flowEvtPreloadFinished:Invoke()
  end
end

-- Original source @PreloadLogic.lua, lines 640-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:GetIsPreloadDone]
PreloadLogic.GetIsPreloadDone = function()
  return getSelfField():GetPreloadDone()
end

-- Original source @PreloadLogic.lua, lines 643-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:PreloadUI]
PreloadLogic.PreloadUI = function()
  PreloadLogic._IncreaseTask()
end

-- Original source @PreloadLogic.lua, lines 647-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_OnUILoaded]
PreloadLogic.OnUILoaded = function()
  PreloadLogic._DecreaseTask()
end

-- Original source @PreloadLogic.lua, lines 651-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_IncreaseTask]
PreloadLogic.IncreaseTask = function()
  local curNum = getSelfField():GetWaitingPreloadTaskNum()
  curNum = curNum + 1
  getSelfField():SetWaitingPreloadTaskNum(curNum)
  loginfo("PreloadLogic IncreaseTask, current task num:" .. curNum)
end

-- Original source @PreloadLogic.lua, lines 659-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.PreloadLogic][string:_DecreaseTask]
PreloadLogic.DecreaseTask = function()
  local curNum = getSelfField():GetWaitingPreloadTaskNum()
  curNum = curNum - 1
  getSelfField():SetWaitingPreloadTaskNum(curNum)
  loginfo("PreloadLogic DecreaseTask, current task num:" .. curNum)
  local bHasStart = getSelfField():GetHasStart()
  if bHasStart and curNum == 0 then
    PreloadLogic.FinishPreload()
  end
end

return PreloadLogic
