-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo
-- Debug sources: @LevelPendingTaskInfo.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LevelPendingTaskInfo = {}

-- Original source @LevelPendingTaskInfo.lua, lines 20-31.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:Ctor]
LevelPendingTaskInfo.Ctor = function(self, levelName, taskId, streamingLevel, handler, taskTargetStatus)
  self.levelName = levelName
  self.taskId = taskId
  self.evtOnTaskComplete = LuaEvent:NewIns("StreamLevel.evtOnTaskComplete" .. levelName)
  self.streamingLevel = streamingLevel
  self.handler = handler
  self.taskTargetStatus = taskTargetStatus
  self._timerHandler = nil
  self._bPendingRemve = false
  self._bIsLoad = taskTargetStatus == EStreamLevelStatus.Shown or taskTargetStatus == EStreamLevelStatus.Loaded
end

-- Original source @LevelPendingTaskInfo.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:GetId]
LevelPendingTaskInfo.GetId = function(self)
  return self.taskId
end

-- Original source @LevelPendingTaskInfo.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:IsPendingRemove]
LevelPendingTaskInfo.IsPendingRemove = function(self)
  return self._bPendingRemve
end

-- Original source @LevelPendingTaskInfo.lua, lines 41-55.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:AddTaskListener]
LevelPendingTaskInfo.AddTaskListener = function(self, fCallback, caller, timeOutTime)
  if self._bPendingRemve then
    logerror("[Catcherzhu] LevelPendingTaskInfo:AddTaskListener -- self._bPendingRemve: ", self._bPendingRemve, debug.traceback())
    return
  end
  self:_InternalTaskTimer(timeOutTime)
  local bIsValidEvt = isvalid(self.evtOnTaskComplete)
  if not bIsValidEvt then
    logerror("[Catcherzhu] LevelPendingTaskInfo:AddTaskListener -- self.evtOnTaskComplete is not valid!!!", debug.traceback())
  end
  if fCallback and bIsValidEvt then
    self.evtOnTaskComplete:AddListener(fCallback, caller)
  end
end

-- Original source @LevelPendingTaskInfo.lua, lines 57-76.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:DoneTask]
LevelPendingTaskInfo.DoneTask = function(self, operateLevelReason)
  if self._bPendingRemve then
    logerror("[Catcherzhu] LevelPendingTaskInfo:DoneTask -- self._bPendingRemve: ", self._bPendingRemve, debug.traceback())
    return
  end
  operateLevelReason = setdefault(operateLevelReason, EOperateStreamLevelReason.Success)
  local bIsValidEvt = isvalid(self.evtOnTaskComplete)
  if bIsValidEvt then
    self.evtOnTaskComplete:Invoke(self.levelName, self.streamingLevel, operateLevelReason)
  else
    logerror("[Catcherzhu] LevelPendingTaskInfo:DoneTask -- self.evtOnTaskComplete is not valid!!!", debug.traceback())
  end
  if operateLevelReason == EOperateStreamLevelReason.Success then
    self:ClearTask()
  else
    self:_ReleaseTimer()
  end
end

-- Original source @LevelPendingTaskInfo.lua, lines 78-101.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:ClearTask]
LevelPendingTaskInfo.ClearTask = function(self)
  self._bPendingRemve = true
  self:_ReleaseTimer()
  if isvalid(self.streamingLevel) then
    local handlerName = MapStatus2HandleName[self.taskTargetStatus]
    if isvalid(self.streamingLevel[handlerName]) then
      self.streamingLevel[handlerName]:Remove(self.handler)
    end
    self.streamingLevel = nil
  end
  if self.handler then
    self.handler = nil
  end
  if self.evtOnTaskComplete then
    if not hasdestroy(self.evtOnTaskComplete) and self.evtOnTaskComplete:IsOwnerAlive() then
      self.evtOnTaskComplete:RemoveAllListener()
    end
    self.evtOnTaskComplete:Release()
    self.evtOnTaskComplete = nil
  end
  self._bPendingRemve = false
end

-- Original source @LevelPendingTaskInfo.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:Destroy]
LevelPendingTaskInfo.Destroy = function(self)
  self:ClearTask()
end

-- Original source @LevelPendingTaskInfo.lua, lines 108-114.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:_InternalTaskTimer]
LevelPendingTaskInfo.InternalTaskTimer = function(self, timeOutTime)
  timeOutTime = setdefault(timeOutTime, GOperateLevelTime)
  self:_ReleaseTimer()
  self._timerHandler = Timer.DelayCall(timeOutTime, function(self)
    self:OnTaskTimeout()
  end, self)
end

-- Original source @LevelPendingTaskInfo.lua, lines 116-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:OnTaskTimeout]
LevelPendingTaskInfo.OnTaskTimeout = function(self)
  logwarning("[Catcherzhu] LevelPendingTaskInfo:_InternalTaskTimer -- EOperateStreamLevelReason.TimeOut -- todo DoneTask, self.levelName: ", self.levelName, ", self._bIsLoad: ", self._bIsLoad)
  if self._bIsLoad then
    Facade.LevelLoadManager:OnStreamLoadLevelCompleteWithReason(self.taskId, self.levelName, EOperateStreamLevelReason.TimeOut)
  else
    Facade.LevelLoadManager:OnStreamUnloadLevelCompleteWithReason(self.taskId, self.levelName, EOperateStreamLevelReason.TimeOut)
  end
end

-- Original source @LevelPendingTaskInfo.lua, lines 125-130.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelPendingTaskInfo][string:_ReleaseTimer]
LevelPendingTaskInfo.ReleaseTimer = function(self)
  if self._timerHandler then
    Timer.CancelDelay(self._timerHandler)
    self._timerHandler = nil
  end
end

return LevelPendingTaskInfo
