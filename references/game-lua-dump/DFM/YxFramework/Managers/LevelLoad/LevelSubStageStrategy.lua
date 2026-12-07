-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy
-- Debug sources: @LevelSubStageStrategy.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LevelSubStageStrategy = {}

-- Original source @LevelSubStageStrategy.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:_InternalCheckLoadedSubStageStack].<upvalue:printtable>.<upvalue:log>
LevelSubStageStrategy.InternalCheckLoadedSubStageStack = function(...)
  logframe("[LevelSubStageStrategy]", ...)
end

-- Original source @LevelSubStageStrategy.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:_InternalCheckLoadedSubStageStack].<upvalue:printtable>
LevelSubStageStrategy.InternalCheckLoadedSubStageStack__L23_26 = function(t, prefix)
  log(prefix)
  logtable(t)
end

-- Original source @LevelSubStageStrategy.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:Destroy]
LevelSubStageStrategy.Destroy = function(self)
  self._loadSubStageLevel = nil
  self._loadSubStageMaxCount = nil
  self._normalSubStageStack = {}
  self._permanentSubStagesList = {}
  self._pendingPross = nil
end

-- Original source @LevelSubStageStrategy.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:Reset]
LevelSubStageStrategy.Reset = function(self)
  self:InitLevelSubStageStrategyData()
end

-- Original source @LevelSubStageStrategy.lua, lines 44-49.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:InitLevelSubStageStrategyData]
LevelSubStageStrategy.InitLevelSubStageStrategyData = function(self)
  self:InitLoadSubStageMaxCount()
  self._useNewStrategy = true
  self._normalSubStageStack = {}
  self._permanentSubStagesList = {}
end

-- Original source @LevelSubStageStrategy.lua, lines 50-55.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:InitLoadSubStageMaxCount]
LevelSubStageStrategy.InitLoadSubStageMaxCount = function(self)
  self._loadSubStageLevel = ELoadSubStageLevel.Low
  self:InitLoadSubStageLevel()
  local defaultMaxCount = ELoadSubStageLevel2Count[ELoadSubStageLevel.Low]
  self._loadSubStageMaxCount = ELoadSubStageLevel2Count[self._loadSubStageLevel] or defaultMaxCount
end

-- Original source @LevelSubStageStrategy.lua, lines 57-68.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:InitLoadSubStageLevel]
LevelSubStageStrategy.InitLoadSubStageLevel = function(self)
  if DFHD_LUA == 1 then
    self._loadSubStageLevel = ELoadSubStageLevel.VeryHigh
    return
  end
  local deviceLevel = PerfGearInst:GetDeviceLevel() or ELoadSubStageLevel.Low
  local bIsNotValid = deviceLevel < ELoadSubStageLevel.VeryLow or deviceLevel > ELoadSubStageLevel.VeryHigh
  if bIsNotValid then
    deviceLevel = ELoadSubStageLevel.Low
  end
  self._loadSubStageLevel = deviceLevel
end

-- Original source @LevelSubStageStrategy.lua, lines 71-97.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:LoadSubStage]
LevelSubStageStrategy.LoadSubStage = function(self, subStage, bIsLoad, unloadPriorityLevel, bNeedUnloadCheck)
  bNeedUnloadCheck = setdefault(bNeedUnloadCheck, true)
  local bIsValid = IsValidSubStagetoSceneName(subStage)
  if not bIsValid then
    logerror("LevelSubStageStrategy:LoadSubStage - subStage:%s is not Valid", __DebugOnly_SubStageName(subStage))
    return
  end
  if not bIsLoad then
    return
  end
  if self._normalSubStageStack == nil then
    logerror("LevelSubStageStrategy:LoadSubStage - self._normalSubStageStack:%s is nil!!!")
    self._normalSubStageStack = {}
  end
  if self._permanentSubStagesList == nil then
    logerror("LevelSubStageStrategy:LoadSubStage - self._permanentSubStagesList:%s is nil!!!")
    self._permanentSubStagesList = {}
  end
  local bIsPermanentSubStage = IsPermanentSubStage(subStage)
  if bIsPermanentSubStage then
    self:_InternalLoadPermanentSubStage(subStage, bIsLoad, bNeedUnloadCheck)
    return
  end
  self:_InternalLoadNormalSubStage(subStage, bIsLoad, unloadPriorityLevel, bNeedUnloadCheck)
end

-- Original source @LevelSubStageStrategy.lua, lines 102-108.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:_InternalLoadPermanentSubStage]
LevelSubStageStrategy.InternalLoadPermanentSubStage = function(self, subStage, bIsLoad, unloadPriorityLevel, bNeedUnloadCheck)
  bNeedUnloadCheck = setdefault(bNeedUnloadCheck, true)
  self._permanentSubStagesList[subStage] = bIsLoad or nil
  if bNeedUnloadCheck then
    self:_InternalCheckLoadedSubStageStack(subStage, bIsLoad, bNeedUnloadCheck)
  end
end

-- Original source @LevelSubStageStrategy.lua, lines 113-142.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:_InternalLoadNormalSubStage]
LevelSubStageStrategy.InternalLoadNormalSubStage = function(self, subStage, bIsLoad, unloadPriorityLevel, bNeedUnloadCheck)
  bNeedUnloadCheck = setdefault(bNeedUnloadCheck, true)
  local bIsAlreadyLoaded = self._normalSubStageStack[subStage] ~= nil
  if not bIsLoad and not bIsAlreadyLoaded then
    logerror("LevelSubStageStrategy:_InternalLoadNormalSubStage - Unload subStage is not Loaded", __DebugOnly_SubStageName(subStage))
    return
  end
  local count = table.nums(self._normalSubStageStack)
  local HallDisplayCtrlManager = UHallDisplayCtrlManager.Get(GetGameInstance())
  if bIsLoad then
    if not bIsAlreadyLoaded then
      local sceneName = MapStage2SceneName[subStage]
      local levelPriority = HallDisplayCtrlManager:GetLevelPriority(sceneName)
      unloadPriorityLevel = unloadPriorityLevel or ELevelPriority.Low
      self._normalSubStageStack[subStage] = {
        subStage = subStage,
        levelPriority = levelPriority,
        openTimes = 0,
        unloadPriorityLevel = unloadPriorityLevel,
        enterTime = os.time()
      }
    else
      local data = self._normalSubStageStack[subStage]
      if data then
        data.openTimes = data.openTimes + 1
        data.enterTime = os.time()
      end
    end
    if bNeedUnloadCheck then
      self:_InternalCheckLoadedSubStageStack(subStage, bIsLoad)
    end
  end
end

-- Original source @LevelSubStageStrategy.lua, lines 145-247.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelSubStageStrategy][string:_InternalCheckLoadedSubStageStack]
LevelSubStageStrategy.InternalCheckLoadedSubStageStack__L145_247 = function(self, subStage, bIsLoad)
  local permanentSubStagesCount = table.nums(self._permanentSubStagesList)
  local normalSubStagesCount = table.nums(self._normalSubStageStack)
  local allCount = permanentSubStagesCount + normalSubStagesCount
  if allCount <= 0 then
    return
  end
  local bNeedRemove = allCount > self._loadSubStageMaxCount and 0 < normalSubStagesCount
  if self._useNewStrategy then
    if bNeedRemove then
      local substageStack = table.values(self._normalSubStageStack)
      table.sort(substageStack, function(a, b)
        if a.unloadPriorityLevel == b.unloadPriorityLevel then
          if a.levelPriority == b.levelPriority then
            return a.enterTime < b.enterTime
          end
          return a.levelPriority < b.levelPriority
        else
          return a.unloadPriorityLevel < b.unloadPriorityLevel
        end
      end)
      local subStageNeedRemove
      for idx, data in ipairs(substageStack) do
        if data and data.subStage ~= subStage then
          subStageNeedRemove = data.subStage
          break
        end
      end
      logwarning("[ Catcher ]LevelSubStageStrategy:_InternalCheckLoadedSubStageStack, subStage: ", subStage)
      printtable(self._normalSubStageStack, "_InternalCheckLoadedSubStageStack, _normalSubStageStack:")
      if subStageNeedRemove and self._pendingPross then
        local needRemoveLoadLevels, noExistSceneSubLevelNames = GetMapStage2SceneSubLevelNames(self._pendingPross)
        local needRemoveLevels = {}
        local removeCount = 0
        for _, levelName in pairs(needRemoveLoadLevels) do
          needRemoveLevels[levelName] = true
          removeCount = removeCount + 1
        end
        for idx, data in ipairs(substageStack) do
          if data.subStage ~= self._pendingPross then
            local needLoadLevels, noExistSceneSubLevelNames = GetMapStage2SceneSubLevelNames(subStage)
            for _, levelName in pairs(needLoadLevels) do
              if needRemoveLevels[levelName] then
                needRemoveLevels[levelName] = nil
                removeCount = removeCount - 1
              end
            end
          end
        end
        if #needRemoveLevels == removeCount then
          local function fOnSubStageUnLoadFinishCallback_Strategy(list, reason, subStage, bIsLoad)
            if reason == 0 and subStage and not bIsLoad then
              self._normalSubStageStack[subStage] = nil
            end
          end
          
          logwarning("[ Strategy Unload - Stack Post Check yonwhuang 命中卸载策略]LevelSubStageStrategy:_InternalCheckLoadedSubStageStack, subStageNeedRemove: ", __DebugOnly_SubStageName(subStageNeedRemove))
          Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(subStageNeedRemove, false, nil, fOnSubStageUnLoadFinishCallback_Strategy)
        else
          local function fOperateFinishCallback(levelName, streamingLevel, operateLevelReason)
            removeCount = removeCount - 1
            
            if removeCount == 0 and self._pendingPross then
              self._normalSubStageStack[self._pendingPross] = nil
            end
          end
          
          for levelName, _ in pairs(needRemoveLevels) do
            logwarning("[ Strategy Unload - Stack Post Check yonwhuang 命中卸载策略]LevelSubStageStrategy:_InternalCheckLoadedSubStageStack, levelNameNeedRemove: " .. levelName)
            Facade.LevelLoadManager:AsyncUnloadStreamLevel(levelName, fOperateFinishCallback)
          end
        end
        logwarning("[ Strategy Unload - Stack Post Check ]LevelSubStageStrategy:_InternalCheckLoadedSubStageStack, subStageNeedRemove: ", __DebugOnly_SubStageName(subStageNeedRemove))
      else
        self._pendingPross = subStageNeedRemove
      end
    end
  else
    local subStageNeedRemove = self._normalSubStageStack[1]
    local bNotRemove = bIsLoad and subStageNeedRemove == subStage or normalSubStagesCount < 2
    if bNotRemove then
      return
    end
    Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(subStageNeedRemove, false, nil, nil)
  end
end

return LevelSubStageStrategy
