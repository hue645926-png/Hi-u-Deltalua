-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LevelLoad.LevelLoadManager
-- Debug sources: @LevelLoadManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LevelLoadManager = {}

-- Original source @LevelLoadManager.lua, lines 34-57.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:Ctor]
LevelLoadManager.Ctor = function(self)
  self._levelLoader = ULuaLevelLoader.Get(GetGameInstance())
  self._mapLevel2LoadedId = {}
  self._mapId2LoadingInfo = {}
  self._mapId2UnloadingInfo = {}
  self._mapId2LoadOutTimeInfo = {}
  self._mapId2UnLoadOutTimeInfo = {}
  self._subStageLoadingInfo = {}
  self._levelNameToSubstage = {}
  self.loadId = 0
  self._loadSubStageStrategy = LevelSubStageStrategy:New()
end

-- Original source @LevelLoadManager.lua, lines 59-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_ClearAllLoadInfos]
LevelLoadManager.ClearAllLoadInfos = function(self)
  logframe("LevelLoadManager ClearAllLoadInfos()")
  for k, loadInfo in pairs(self._mapId2LoadingInfo) do
    if loadInfo and not hasdestroy(loadInfo) then
      loadInfo:Release()
    end
  end
  for k, unloadInfo in pairs(self._mapId2UnloadingInfo) do
    if unloadInfo and not hasdestroy(unloadInfo) then
      unloadInfo:Release()
    end
  end
  for k, unloadInfo in pairs(self._mapId2LoadOutTimeInfo) do
    if unloadInfo and not hasdestroy(unloadInfo) then
      unloadInfo:Release()
    end
  end
  for k, unloadInfo in pairs(self._mapId2UnLoadOutTimeInfo) do
    if unloadInfo and not hasdestroy(unloadInfo) then
      unloadInfo:Release()
    end
  end
  for levelName, loadedId in pairs(self._mapLevel2LoadedId) do
    if loadedId and not self:CheckIsStreamLevelLoadedByName(levelName) then
      self._mapLevel2LoadedId[levelName] = false
      if IsInEditor() then
        logwarning("[ SHE1 _ClearAllLoadInfos - 当前关卡Loaded状态改变]-- ", levelName, loadedId, "->", false)
      end
    end
  end
  self._mapId2LoadingInfo = {}
  self._mapId2UnloadingInfo = {}
  self._mapId2LoadOutTimeInfo = {}
  self._mapId2UnLoadOutTimeInfo = {}
end

-- Original source @LevelLoadManager.lua, lines 101-127.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_CheckCanStartLoading]
LevelLoadManager.CheckCanStartLoading = function(self, levelName)
  local logfunc = not VersionUtil.IsShipping() and logwarning or loginfo
  for id, loadingInfo in pairs(self._mapId2LoadingInfo) do
    if loadingInfo.levelName == levelName then
      logfunc("[ GameFlow Debug ] ******* LevelLoadManager:CheckCanStartLoading 正在加载，请勿重复，取消本次", levelName)
      return ECheckResult.DuplicateTask, loadingInfo:GetId()
    end
  end
  for id, loadingInfo in pairs(self._mapId2LoadOutTimeInfo) do
    if loadingInfo.levelName == levelName then
      logfunc("[ GameFlow Debug ] ******* LevelLoadManager:CheckCanStartLoading 超时加载了，请勿重复，取消本次", levelName)
      return ECheckResult.OutTimeTask, loadingInfo:GetId()
    end
  end
  if self:CheckIsStreamLevelLoadedByName(levelName) then
    if self._mapLevel2LoadedId[levelName] then
      logfunc("[ GameFlow Debug ] ******* LevelLoadManager:CheckCanStartLoading 已经加载，取消本次", levelName)
      return ECheckResult.DoneTask, self._mapLevel2LoadedId[levelName]
    end
  elseif self._mapLevel2LoadedId[levelName] then
    self._mapLevel2LoadedId[levelName] = false
  end
  self.loadId = self.loadId + 1
  return ECheckResult.NewTask, self.loadId
end

-- Original source @LevelLoadManager.lua, lines 129-149.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_CheckCanStartUnloading]
LevelLoadManager.CheckCanStartUnloading = function(self, levelName)
  local logfunc = not VersionUtil.IsShipping() and logwarning or loginfo
  for id, unloadingInfo in pairs(self._mapId2UnloadingInfo) do
    if unloadingInfo.levelName == levelName then
      logfunc("LevelLoadManager:CheckCanStartLoading 正在卸载，请勿重复，取消本次", levelName)
      return ECheckResult.DuplicateTask, unloadingInfo:GetId()
    end
  end
  for id, unloadingInfo in pairs(self._mapId2UnLoadOutTimeInfo) do
    if unloadingInfo.levelName == levelName then
      logfunc("LevelLoadManager:CheckCanStartLoading 卸载超时了，请勿重复，取消本次", levelName)
      return ECheckResult.OutTimeTask, unloadingInfo:GetId()
    end
  end
  if not self._mapLevel2LoadedId[levelName] then
    logfunc("LevelLoadManager:CheckCanStartLoading 已经卸载，取消本次", levelName)
    return ECheckResult.DoneTask
  end
  self.loadId = self.loadId + 1
  return ECheckResult.NewTask, self.loadId
end

-- Original source @LevelLoadManager.lua, lines 151-158.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:Reset]
LevelLoadManager.Reset = function(self)
  loginfo("LevelLoadManager Reset()")
  self:_ClearAllLoadInfos()
  if isvalid(self._loadSubStageStrategy) then
    self._loadSubStageStrategy:Reset()
  end
end

-- Original source @LevelLoadManager.lua, lines 160-173.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:Destroy]
LevelLoadManager.Destroy = function(self)
  logwarning("LevelLoadManager Destroy()")
  if isvalid(self._levelLoader) then
    self._levelLoader.OnLoadStreamLevelComplete:Clear()
    self._levelLoader.OnUnloadStreamLevelComplete:Clear()
    self._levelLoader = nil
  end
  self:_ClearAllLoadInfos()
  if self._loadSubStageStrategy and not hasdestroy(self._loadSubStageStrategy) then
    self._loadSubStageStrategy:Release()
  end
end

-- Original source @LevelLoadManager.lua, lines 176-180.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:OnGameFlowChangeLeave]
LevelLoadManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if not GF_CheckIsLoadingFlowType(gameFlowType) and not GF_CheckIsHallLobbyFlowType(gameFlowType) then
    self:Reset()
  end
end

-- Original source @LevelLoadManager.lua, lines 183-184.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:OnGameFlowChangeEnter]
LevelLoadManager.OnGameFlowChangeEnter = function(self, gameFlowType)
end

-- Original source @LevelLoadManager.lua, lines 186-189.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:OnPostManagerCleanUp]
LevelLoadManager.OnPostManagerCleanUp = function(self)
  self:Reset()
  self._mapLevel2LoadedId = {}
end

-- Original source @LevelLoadManager.lua, lines 193-202.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_ManuelTriggerTaskCallback]
LevelLoadManager.ManuelTriggerTaskCallback = function(self, levelName, fCallback, caller, streamingLevel)
  logframe("LevelLoadManager:_ManuelTriggerTaskCallback:", levelName, fCallback, caller, streamingLevel)
  if fCallback then
    local evtOnTaskComplete = LuaEvent:NewIns("LevelLoadManager.evtOnTaskComplete")
    evtOnTaskComplete:AddListener(fCallback, caller)
    evtOnTaskComplete:Invoke(levelName, streamingLevel)
    evtOnTaskComplete:RemoveAllListener()
    evtOnTaskComplete:Release()
  end
end

-- Original source @LevelLoadManager.lua, lines 212-257.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_AsyncLoadStreamLevel]
LevelLoadManager.AsyncLoadStreamLevel = function(self, levelName, fCallback, caller, bMakeVisibleAfterLoad, bShouldBlockOnUnload, timeOutTime)
  logframe("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncLoadStreamLevel:", levelName, fCallback, caller, bMakeVisibleAfterLoad, bShouldBlockOnUnload)
  loginfo(debug.traceback())
  bMakeVisibleAfterLoad = setdefault(bMakeVisibleAfterLoad, true)
  bShouldBlockOnUnload = setdefault(bShouldBlockOnUnload, false)
  local world = GetWorld()
  if world and isvalid(world) then
    local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
    if streamingLevel then
      local checkResult, loadId = self:_CheckCanStartLoading(levelName)
      if checkResult == ECheckResult.NewTask then
        local pendingStatus = bMakeVisibleAfterLoad and EStreamLevelStatus.Shown or EStreamLevelStatus.Loaded
        local handlerName = MapStatus2HandleName[pendingStatus]
        local handler = streamingLevel[handlerName]:Add(CreateCPlusCallBack(self._OnStreamLoadLevelComplete, self, bMakeVisibleAfterLoad, loadId, levelName))
        local loadInfo = LevelPendingTaskInfo:New(levelName, loadId, streamingLevel, handler, pendingStatus)
        loadInfo:AddTaskListener(fCallback, caller, timeOutTime)
        self._mapId2LoadingInfo[loadId] = loadInfo
        self._levelLoader:RequestLoadStreamLevel(levelName, bMakeVisibleAfterLoad, bShouldBlockOnUnload)
        loginfo("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncLoadStreamLevel loadId:", loadId, bMakeVisibleAfterLoad, bShouldBlockOnUnload, levelName)
      elseif checkResult == ECheckResult.DoneTask then
        self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
        loginfo("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncLoadStreamLevel cancel, always load finished", levelName)
      elseif checkResult == ECheckResult.OutTimeTask then
        local loadInfo = self._mapId2LoadOutTimeInfo[levelName]
        if loadInfo then
          loadInfo:AddTaskListener(fCallback, caller, timeOutTime)
          loginfo("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncLoadStreamLevel cancel, add to duplicate load info from outload")
        end
      else
        local loadInfo = self._mapId2LoadingInfo[loadId]
        if loadInfo then
          loadInfo:AddTaskListener(fCallback, caller, timeOutTime)
          loginfo("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncLoadStreamLevel cancel, add to duplicate load info", levelName)
        end
      end
      return loadId
    else
      local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
      self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
      logerror("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncLoadStreamLevel failed, isnot streamingLevel", levelName, debug.traceback())
    end
  end
  return nil
end

-- Original source @LevelLoadManager.lua, lines 259-266.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_OnStreamLoadLevelComplete]
LevelLoadManager.OnStreamLoadLevelComplete = function(self, bMakeVisibleAfterLoad, loadId, levelName)
  if bMakeVisibleAfterLoad then
    loginfo("LevelLoadManager:_AsyncLoadStreamLevel OnLevelShown loadId:", loadId, levelName)
  else
    loginfo("LevelLoadManager:_AsyncLoadStreamLevel OnLevelLoaded loadId:", loadId, levelName)
  end
  self:_InternalStreamLoadLevelComplete(loadId, levelName)
end

-- Original source @LevelLoadManager.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:OnStreamLoadLevelCompleteWithReason]
LevelLoadManager.OnStreamLoadLevelCompleteWithReason = function(self, loadId, levelName, operateLevelReason)
  self:_InternalStreamLoadLevelComplete(loadId, levelName, operateLevelReason)
end

-- Original source @LevelLoadManager.lua, lines 273-296.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_InternalStreamLoadLevelComplete]
LevelLoadManager.InternalStreamLoadLevelComplete = function(self, loadId, levelName, operateLevelReason)
  operateLevelReason = setdefault(operateLevelReason, EOperateStreamLevelReason.Success)
  local loadInfo = self._mapId2LoadingInfo[loadId] or self._mapId2LoadOutTimeInfo[levelName]
  loginfo("LevelLoadManager:_InternalStreamLoadLevelComplete", tostring(operateLevelReason), levelName, loadInfo)
  if operateLevelReason == EOperateStreamLevelReason.Success then
    self._mapLevel2LoadedId[levelName] = loadId
    loginfo("LevelLoadManager:_InternalStreamLoadLevelComplete ", levelName, loadId)
    if self._mapId2LoadOutTimeInfo[levelName] then
      loginfo("LevelLoadManager:_InternalStreamLoadLevelComplete", self._mapId2LoadOutTimeInfo[levelName])
      self._mapId2LoadOutTimeInfo[levelName] = nil
    end
    if self._mapId2UnLoadOutTimeInfo[levelName] then
      self._mapId2UnLoadOutTimeInfo[levelName] = nil
    end
    self._mapId2LoadingInfo[loadId] = nil
    self:_CheckCurStateLevelAllLoaded(levelName)
  else
    self._mapId2LoadOutTimeInfo[levelName] = self._mapId2LoadingInfo[loadId]
  end
  if loadInfo then
    loadInfo:DoneTask(operateLevelReason)
  end
end

-- Original source @LevelLoadManager.lua, lines 298-331.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_CheckCurStateLevelAllLoaded]
LevelLoadManager.CheckCurStateLevelAllLoaded = function(self, levelName)
  local substage = self._levelNameToSubstage[levelName] or 0
  local curHallDisplaySubStage = Facade.HallSceneManager:GetCurSubStageType()
  loginfo("LevelLoadManager:_CheckCurStateLevelAllLoaded", levelName, substage, curHallDisplaySubStage)
  if substage == curHallDisplaySubStage then
    local needLoadLevels, noExistSceneSubLevelNames
    if curHallDisplaySubStage == ESubStage.MainFlowLobby then
      local sceneKey = HallLobbyHelperTool.GetLobbySceneKey()
      needLoadLevels, noExistSceneSubLevelNames = HallLobbyHelperTool.GetLobbySublevels(sceneKey)
    else
      needLoadLevels, noExistSceneSubLevelNames = GetMapStage2SceneSubLevelNames(curHallDisplaySubStage)
    end
    local bAllLoaded = true
    for k, levelName in pairs(needLoadLevels) do
      if levelName and self._mapId2LoadOutTimeInfo[levelName] then
        loginfo("LevelLoadManager:_CheckCurStateLevelAllLoaded bAllLoaded is false  ", levelName)
        bAllLoaded = false
        break
      end
    end
    loginfo("LevelLoadManager:_CheckCurStateLevelAllLoaded Is All Load  ", bAllLoaded, curHallDisplaySubStage)
    if bAllLoaded then
      if curHallDisplaySubStage then
        self._subStageLoadingInfo[curHallDisplaySubStage] = nil
      end
      Facade.HallSceneManager:SetEnvironment(curHallDisplaySubStage)
      if curHallDisplaySubStage == ESubStage.MainFlowLobby then
        LuaGlobalEvents.evtLobbySceneLoaded:Invoke()
      else
        LuaGlobalEvents.evtSceneLoaded:Invoke(curHallDisplaySubStage)
      end
    end
  end
end

-- Original source @LevelLoadManager.lua, lines 342-385.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_AsyncUnloadStreamLevel]
LevelLoadManager.AsyncUnloadStreamLevel = function(self, levelName, fCallback, caller, bTriggerWhenHidden, bShouldBlockOnUnload, timeOutTime)
  loginfo("LevelLoadManager:_AsyncUnloadStreamLevel:", levelName, fCallback, caller, bTriggerWhenHidden, bShouldBlockOnUnload)
  bTriggerWhenHidden = setdefault(bTriggerWhenHidden, true)
  bShouldBlockOnUnload = setdefault(bShouldBlockOnUnload, false)
  local world = GetWorld()
  if world and isvalid(world) then
    local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
    if streamingLevel then
      local checkResult, unloadId = self:_CheckCanStartUnloading(levelName)
      if checkResult == ECheckResult.NewTask then
        local pendingStatus = bTriggerWhenHidden and EStreamLevelStatus.Hidden or EStreamLevelStatus.Unloaded
        local handlerName = MapStatus2HandleName[pendingStatus]
        local handler = streamingLevel[handlerName]:Add(CreateCPlusCallBack(self._OnStreamUnloadLevelComplete, self, bTriggerWhenHidden, unloadId, levelName))
        local loadInfo = LevelPendingTaskInfo:New(levelName, unloadId, streamingLevel, handler, pendingStatus)
        loadInfo:AddTaskListener(fCallback, caller, timeOutTime)
        self._mapId2UnloadingInfo[unloadId] = loadInfo
        self._levelLoader:RequestUnloadStreamLevel(levelName, bShouldBlockOnUnload)
        loginfo("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncUnloadStreamLevel loadId:", unloadId, bShouldBlockOnUnload, levelName)
      elseif checkResult == ECheckResult.DoneTask then
        self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
        loginfo("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncUnloadStreamLevel cancel, always unload finished", levelName)
      elseif checkResult == ECheckResult.OutTimeTask then
        local unloadInfo = self._mapId2UnLoadOutTimeInfo[levelName]
        if unloadInfo then
          unloadInfo:AddTaskListener(fCallback, caller, timeOutTime)
          loginfo("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncUnloadStreamLevel cancel, add to duplicate unload info from outtime")
        end
      else
        local unloadInfo = self._mapId2UnloadingInfo[unloadId]
        if unloadInfo then
          unloadInfo:AddTaskListener(fCallback, caller, timeOutTime)
          loginfo("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncUnloadStreamLevel cancel, add to duplicate unload info", levelName)
        end
      end
      return unloadId
    else
      local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
      self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
      logerror("[ GameFlow Debug ] ******* LevelLoadManager:_AsyncUnloadStreamLevel failed, streamingLevel isnot exist", levelName)
    end
  end
  return nil
end

-- Original source @LevelLoadManager.lua, lines 389-396.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_OnStreamUnloadLevelComplete]
LevelLoadManager.OnStreamUnloadLevelComplete = function(self, bTriggerWhenHidden, unloadId, levelName)
  if bTriggerWhenHidden then
    loginfo("LevelLoadManager:_AsyncUnloadStreamLevel OnLevelHidden unloadId:", unloadId, levelName)
  else
    loginfo("LevelLoadManager:_AsyncUnloadStreamLevel OnLevelUnloaded unloadId:", unloadId, levelName)
  end
  self:_InternalStreamUnloadLevelComplete(unloadId, levelName)
end

-- Original source @LevelLoadManager.lua, lines 399-401.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:OnStreamUnloadLevelCompleteWithReason]
LevelLoadManager.OnStreamUnloadLevelCompleteWithReason = function(self, loadId, levelName, operateLevelReason)
  self:_InternalStreamUnloadLevelComplete(loadId, levelName, operateLevelReason)
end

-- Original source @LevelLoadManager.lua, lines 403-417.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_InternalStreamUnloadLevelComplete]
LevelLoadManager.InternalStreamUnloadLevelComplete = function(self, unloadId, levelName, operateLevelReason)
  operateLevelReason = setdefault(operateLevelReason, EOperateStreamLevelReason.Success)
  local loadInfo = self._mapId2UnloadingInfo[unloadId]
  if loadInfo then
    loadInfo:DoneTask(operateLevelReason)
    loginfo("LevelLoadManager:_InternalStreamUnloadLevelComplete", tostring(operateLevelReason), levelName)
    if operateLevelReason == EOperateStreamLevelReason.Success then
      self._mapLevel2LoadedId[levelName] = false
    else
      local loadInfo = self._mapId2UnloadingInfo[unloadId]
      self._mapId2UnLoadOutTimeInfo[levelName] = loadInfo
    end
    self._mapId2UnloadingInfo[unloadId] = nil
  end
end

-- Original source @LevelLoadManager.lua, lines 427-439.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncOnlyLoadStreamLevel]
LevelLoadManager.AsyncOnlyLoadStreamLevel = function(self, levelName, fCallback, caller, bShouldBlockOnUnload, timeOutTime)
  if self:CheckIsStreamLevelLoadedByName(levelName) then
    local world = GetWorld()
    if world and isvalid(world) then
      local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
      self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
      return
    end
  else
    local bMakeVisibleAfterLoad = false
    self:_AsyncLoadStreamLevel(levelName, fCallback, caller, bMakeVisibleAfterLoad, bShouldBlockOnUnload, timeOutTime)
  end
end

-- Original source @LevelLoadManager.lua, lines 445-462.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncRemoveStreamLevel]
LevelLoadManager.AsyncRemoveStreamLevel = function(self, levelName, fCallback, caller)
  local world = GetWorld()
  if world and isvalid(world) then
    local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
    if self:CheckIsStreamLevelVisibleByName(levelName) then
      local result = self:SetStreamLevelVisible(streamingLevel, false)
      if result then
        self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
      else
        self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
        logframe("AsyncRemoveStreamLevel but level isnt loaded", levelName)
      end
    else
      self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
    end
  end
end

-- Original source @LevelLoadManager.lua, lines 469-491.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncLoadStreamLevel]
LevelLoadManager.AsyncLoadStreamLevel__L469_491 = function(self, levelName, fCallback, caller, bShouldBlockOnUnload, timeOutTime)
  loginfo("LevelLoadManager:AsyncLoadStreamLevel  ", tostring(levelName))
  local world = GetWorld()
  if world and isvalid(world) then
    local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
    if self:CheckIsStreamLevelVisibleByName(levelName) then
      self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
      return
    else
      local result = self:SetStreamLevelVisible(streamingLevel, true)
      loginfo("LevelLoadManager:AsyncLoadStreamLevel  SetStreamLevelVisible", tostring(result))
      if result then
        local curHallDisplaySubStage = Facade.HallSceneManager:GetCurSubStageType()
        loginfo("LevelLoadManager:AsyncLoadStreamLevel  SetStreamLevelVisible", tostring(curHallDisplaySubStage), self._mapLevel2LoadedId[levelName])
        self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
        return
      else
        local bMakeVisibleAfterLoad = true
        self:_AsyncLoadStreamLevel(levelName, fCallback, caller, bMakeVisibleAfterLoad, bShouldBlockOnUnload, timeOutTime)
      end
    end
  end
end

-- Original source @LevelLoadManager.lua, lines 498-509.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncUnloadStreamLevel]
LevelLoadManager.AsyncUnloadStreamLevel__L498_509 = function(self, levelName, fCallback, caller, bShouldBlockOnUnload, timeOutTime)
  local world = GetWorld()
  if world and isvalid(world) then
    local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
    if self:CheckIsStreamLevelLoadedByName(levelName) then
      self:_AsyncUnloadStreamLevel(levelName, fCallback, caller, true, bShouldBlockOnUnload, timeOutTime)
    else
      self:_ManuelTriggerTaskCallback(levelName, fCallback, caller, streamingLevel)
      return
    end
  end
end

-- Original source @LevelLoadManager.lua, lines 514-524.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:CheckIsStreamLevelLoadedBySubStage]
LevelLoadManager.CheckIsStreamLevelLoadedBySubStage = function(self, eSubStage)
  local needLoadLevels, noExistSceneSubLevelNames = GetMapStage2SceneSubLevelNames(eSubStage)
  local bAllLoaded = true
  for k, levelName in pairs(needLoadLevels) do
    if self._mapId2LoadOutTimeInfo[levelName] or not self._mapLevel2LoadedId[levelName] then
      bAllLoaded = false
      break
    end
  end
  return bAllLoaded
end

-- Original source @LevelLoadManager.lua, lines 526-545.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:CheckIsStreamLevelLoadedByName]
LevelLoadManager.CheckIsStreamLevelLoadedByName = function(self, levelName)
  local result = false
  local world = GetWorld()
  if world and isvalid(world) then
    local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
    if streamingLevel and streamingLevel:IsLevelLoaded() then
      result = true
    end
    loginfo("LevelLoadManager:CheckIsStreamLevelLoadedByName:", levelName, result)
  end
  if self._mapLevel2LoadedId[levelName] and not result then
    self._mapLevel2LoadedId[levelName] = false
  end
  loginfo("LevelLoadManager:CheckIsStreamLevelLoadedByName:", levelName, result)
  return result
end

-- Original source @LevelLoadManager.lua, lines 547-562.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:CheckIsStreamLevelVisibleByName]
LevelLoadManager.CheckIsStreamLevelVisibleByName = function(self, levelName)
  local result = false
  if self:CheckIsStreamLevelLoadedByName(levelName) then
    local world = GetWorld()
    if world and isvalid(world) then
      local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
      if streamingLevel and streamingLevel:IsLevelVisible() then
        result = true
      end
    end
    loginfo("LevelLoadManager:CheckIsStreamLevelVisibleByName:", levelName, result)
  end
  return result
end

-- Original source @LevelLoadManager.lua, lines 564-572.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:SetLevelVisible]
LevelLoadManager.SetLevelVisible = function(self, needLoadLevels, bShouldVisible)
  for _, levelName in pairs(needLoadLevels) do
    local world = GetWorld()
    if world and isvalid(world) then
      local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
      self:SetStreamLevelVisible(streamingLevel, bShouldVisible)
    end
  end
end

-- Original source @LevelLoadManager.lua, lines 575-585.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:SetStreamLevelVisible]
LevelLoadManager.SetStreamLevelVisible = function(self, streamingLevel, bShouldVisible)
  local result = false
  if streamingLevel and streamingLevel.IsLevelLoaded and streamingLevel:IsLevelLoaded() then
    streamingLevel:SetShouldBeVisible(bShouldVisible)
    result = true
  end
  logframe("LevelLoadManager:SetStreamLevelVisible:", streamingLevel, result)
  return result
end

-- Original source @LevelLoadManager.lua, lines 595-599.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncOpenPersistLevel]
LevelLoadManager.AsyncOpenPersistLevel = function(self, levelName, fCallback, caller, bAbsolute, optionStr)
end

-- Original source @LevelLoadManager.lua, lines 601-602.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_OnOpenPersistLevelComplete]
LevelLoadManager.OnOpenPersistLevelComplete = function(self)
end

-- Original source @LevelLoadManager.lua, lines 710-734.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncOperateStreamLevelsBySubStage]
LevelLoadManager.AsyncOperateStreamLevelsBySubStage = function(self, subStage, bIsLoad, fPerLevelFinishCallback, fAllLevelFinishCallback, bShouldBlock, timeOutTime, unloadPriorityLevel, bNeedUnloadCheck)
  bShouldBlock = setdefault(bShouldBlock, false)
  bNeedUnloadCheck = setdefault(bNeedUnloadCheck, true)
  local bIsValid = isvalid(self._loadSubStageStrategy)
  if bIsValid then
    self._loadSubStageStrategy:LoadSubStage(subStage, bIsLoad, unloadPriorityLevel, bNeedUnloadCheck)
  else
    logerror("LevelLoadManager:AsyncOperateStreamLevelsBySubStage - self._loadSubStageStrategy is Error")
  end
  self._subStageLoadingInfo[subStage] = true
  local fOnProcessAllLevelFinishCallback = CreateCallBack(function(self, list, reason)
    if fAllLevelFinishCallback then
      fAllLevelFinishCallback(list, reason, subStage, bIsLoad)
    end
    self._subStageLoadingInfo[subStage] = nil
  end, self)
  local needLoadLevels, noExistSceneSubLevelNames = GetMapStage2SceneSubLevelNames(subStage)
  for _, levelName in pairs(needLoadLevels) do
    self._levelNameToSubstage[levelName] = subStage
  end
  self:_InternalAsyncOperateStreamLevels(needLoadLevels, noExistSceneSubLevelNames, bIsLoad, fPerLevelFinishCallback, fOnProcessAllLevelFinishCallback, bShouldBlock, timeOutTime)
end

-- Original source @LevelLoadManager.lua, lines 736-760.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncOperateStreamLevelsBySubStageWithUIID]
LevelLoadManager.AsyncOperateStreamLevelsBySubStageWithUIID = function(self, uiNvd, subStage, bIsLoad, fPerLevelFinishCallback, fAllLevelFinishCallback, bShouldBlock, timeOutTime, unloadPriorityLevel, bNeedUnloadCheck)
  bShouldBlock = setdefault(bShouldBlock, false)
  bNeedUnloadCheck = setdefault(bNeedUnloadCheck, true)
  local bIsValid = isvalid(self._loadSubStageStrategy)
  if bIsValid then
    self._loadSubStageStrategy:LoadSubStage(subStage, bIsLoad, unloadPriorityLevel, bNeedUnloadCheck)
  else
    logerror("LevelLoadManager:AsyncOperateStreamLevelsBySubStage - self._loadSubStageStrategy is Error")
  end
  self._subStageLoadingInfo[subStage] = true
  local fOnProcessAllLevelFinishCallback = CreateCallBack(function(self, list, reason)
    if fAllLevelFinishCallback then
      fAllLevelFinishCallback(list, reason, subStage, bIsLoad)
    end
    self._subStageLoadingInfo[subStage] = nil
  end, self)
  local needLoadLevels, noExistSceneSubLevelNames = GetMapStage2SceneSubLevelNames(subStage)
  for _, levelName in pairs(needLoadLevels) do
    self._levelNameToSubstage[levelName] = subStage
  end
  self:_InternalAsyncOperateStreamLevels(needLoadLevels, noExistSceneSubLevelNames, bIsLoad, fPerLevelFinishCallback, fOnProcessAllLevelFinishCallback, bShouldBlock, timeOutTime)
end

-- Original source @LevelLoadManager.lua, lines 767-773.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncOperateStreamLevelsByMapSceneName]
LevelLoadManager.AsyncOperateStreamLevelsByMapSceneName = function(self, mapSceneName, bIsLoad, fPerLevelFinishCallback, fAllLevelFinishCallback, bShouldBlock, timeOutTime)
  bShouldBlock = setdefault(bShouldBlock, false)
  local needLoadLevels, noExistSceneSubLevelNames = GetMapSceneName2SceneSubLevelNames(mapSceneName)
  self:_InternalAsyncOperateStreamLevels(needLoadLevels, noExistSceneSubLevelNames, bIsLoad, fPerLevelFinishCallback, fAllLevelFinishCallback, bShouldBlock, timeOutTime)
end

-- Original source @LevelLoadManager.lua, lines 775-778.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncOperateStreamLevels]
LevelLoadManager.AsyncOperateStreamLevels = function(self, needLoadLevels, noExistSceneSubLevelNames, bIsLoad, fPerLevelFinishCallback, fAllLevelFinishCallback, bShouldBlock, timeOutTime)
  bShouldBlock = setdefault(bShouldBlock, false)
  self:_InternalAsyncOperateStreamLevels(needLoadLevels, noExistSceneSubLevelNames, bIsLoad, fPerLevelFinishCallback, fAllLevelFinishCallback, bShouldBlock, timeOutTime)
end

-- Original source @LevelLoadManager.lua, lines 787-849.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_InternalAsyncOperateStreamLevels]
LevelLoadManager.InternalAsyncOperateStreamLevels = function(self, needLoadLevels, noExistSceneSubLevelNames, bIsLoad, fPerLevelFinishCallback, fAllLevelFinishCallback, bShouldBlock, timeOutTime)
  local loadCount = #needLoadLevels + #noExistSceneSubLevelNames
  local allOpeateLevelInfoList = {}
  local allOperateLevelReason = EOperateStreamLevelReason.Success

  local function fOperateFinishCallback(levelName, streamingLevel, operateLevelReason)
    operateLevelReason = setdefault(operateLevelReason, EOperateStreamLevelReason.Success)
    if fPerLevelFinishCallback then
      fPerLevelFinishCallback(levelName, streamingLevel, operateLevelReason)
    end
    allOperateLevelReason = allOperateLevelReason | operateLevelReason
    loadCount = loadCount - 1
    local levelInfo = {
      levelName = levelName,
      streamingLevel = streamingLevel,
      operateLevelReason = operateLevelReason
    }
    table.insert(allOpeateLevelInfoList, levelInfo)
    local bSuccess = operateLevelReason == EOperateStreamLevelReason.Success
    if not bSuccess then
      logerror("LevelLoadManager:_InternalAsyncOperateStreamLevels - levelName: ", levelName, " Operate Error Reason: ", operateLevelReason)
    end
    logerror("LevelLoadManager:_InternalAsyncOperateStreamLevels - levelName: ", levelName, " Operate Error Reason: ", operateLevelReason, " Load Count", loadCount)
    if loadCount == 0 and fAllLevelFinishCallback then
      fAllLevelFinishCallback(allOpeateLevelInfoList, allOperateLevelReason)
    end
  end

  if isvalid(noExistSceneSubLevelNames) then
    for _, levelName in pairs(noExistSceneSubLevelNames) do
      self:AsyncOperateNotExistLevel(levelName, fOperateFinishCallback)
    end
  end
  if isvalid(needLoadLevels) then
    if bIsLoad then
      for _, levelName in pairs(needLoadLevels) do
        self:AsyncLoadStreamLevel(levelName, fOperateFinishCallback, nil, bShouldBlock, timeOutTime)
      end
    else
      for _, levelName in pairs(needLoadLevels) do
        local world = GetWorld()
        if world and isvalid(world) then
          local streamingLevel = UGameplayStatics.GetStreamingLevel(world, levelName)
          local result = self:SetStreamLevelVisible(streamingLevel, false)
          self:AsyncUnloadStreamLevel(levelName, fOperateFinishCallback, nil, bShouldBlock, timeOutTime)
        end
      end
    end
  end
end

-- Original source @LevelLoadManager.lua, lines 852-859.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:InitSubStageStrategy]
LevelLoadManager.InitSubStageStrategy = function(self)
  local bIsValid = isvalid(self._loadSubStageStrategy)
  if bIsValid then
    self._loadSubStageStrategy:InitLoadSubStageMaxCount()
  else
    logerror("LevelLoadManager:AsyncOperateStreamLevelsBySubStage - self._loadSubStageStrategy is Error")
  end
end

-- Original source @LevelLoadManager.lua, lines 864-866.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:AsyncOperateNotExistLevel]
LevelLoadManager.AsyncOperateNotExistLevel = function(self, levelName, fCallback)
  self:_ManuelTriggerNotExistTaskCallback(levelName, fCallback, nil, nil)
end

-- Original source @LevelLoadManager.lua, lines 868-877.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:_ManuelTriggerNotExistTaskCallback]
LevelLoadManager.ManuelTriggerNotExistTaskCallback = function(self, levelName, fCallback, caller, streamingLevel)
  if fCallback then
    local evtOnNotExistTaskComplete = LuaEvent:NewIns("LevelLoadManager.evtOnNotExistTaskComplete")
    evtOnNotExistTaskComplete:AddListener(fCallback, caller)
    evtOnNotExistTaskComplete:Invoke(levelName, streamingLevel, EOperateStreamLevelReason.NotExist)
    evtOnNotExistTaskComplete:RemoveAllListener()
    evtOnNotExistTaskComplete:Release()
  end
end

-- Original source @LevelLoadManager.lua, lines 879-883.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:CancelLoadById]
LevelLoadManager.CancelLoadById = function(self, loadId)
  if isvalid(self._levelLoader) then
    self._levelLoader:CancelLoad(loadId)
  end
end

-- Original source @LevelLoadManager.lua, lines 886-921.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelLoadManager][string:UnLoadAllLevelExceptMainAndCurrent]
LevelLoadManager.UnLoadAllLevelExceptMainAndCurrent = function(self, ignoreStage)
  ignoreStage = setdefault(ignoreStage, nil)
  local curHallDisplaySubStage = Facade.HallSceneManager:GetCurSubStageType()
  local mustLevel = {}
  local currentLoadLevels, noExistCurrentLoadLevels = GetMapStage2SceneSubLevelNames(curHallDisplaySubStage)
  for k, levelName in pairs(currentLoadLevels) do
    mustLevel[levelName] = true
  end
  local lobbyLoadLevels, noExistLobbyLoadLevels = GetMapStage2SceneSubLevelNames(ESubStage.MainFlowLobby)
  for k, levelName in pairs(lobbyLoadLevels) do
    mustLevel[levelName] = true
  end
  if ignoreStage then
    local ignoreLoadLevels, noExistIgnoreLoadLevels = GetMapStage2SceneSubLevelNames(ignoreStage)
    for k, levelName in pairs(ignoreLoadLevels) do
      mustLevel[levelName] = true
    end
  end
  local needRemoveLevels = {}
  local needNoExitLevels = {}
  for k, substage in pairs(ESubStage) do
    if not self._subStageLoadingInfo[substage] and substage ~= curHallDisplaySubStage and substage ~= ESubStage.MainFlowLobby and (ignoreStage == nil or substage ~= ignoreStage) then
      local substageLoadLevels, noExistSubstageLoadLevels = GetMapStage2SceneSubLevelNames(substage)
      for k, levelName in pairs(substageLoadLevels) do
        if not mustLevel[levelName] then
          table.insert(needRemoveLevels, levelName)
        end
      end
    end
  end
  self:AsyncOperateStreamLevels(needRemoveLevels, needNoExitLevels, false)
end

return LevelLoadManager
