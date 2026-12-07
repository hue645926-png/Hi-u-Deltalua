-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LevelLoad.LevelTaskInfo
-- Debug sources: @LevelTaskInfo.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LevelTaskInfo = {}

-- Original source @LevelTaskInfo.lua, lines 19-26.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelTaskInfo][string:Ctor]
LevelTaskInfo.Ctor = function(self, levelName, taskId, streamingLevel, handler, bIsLoad)
  self.levelName = levelName
  self.taskId = taskId
  self.evtOnTaskComplete = LuaEvent:NewIns("StreamLevel.evtOnTaskComplete" .. levelName)
  self.streamingLevel = streamingLevel
  self.handler = handler
  self.bIsLoad = bIsLoad
end

-- Original source @LevelTaskInfo.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelTaskInfo][string:GetId]
LevelTaskInfo.GetId = function(self)
  return self.taskId
end

-- Original source @LevelTaskInfo.lua, lines 32-36.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelTaskInfo][string:AddTaskListener]
LevelTaskInfo.AddTaskListener = function(self, fCallback, caller)
  if fCallback then
    self.evtOnTaskComplete:AddListener(fCallback, caller)
  end
end

-- Original source @LevelTaskInfo.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelTaskInfo][string:DoneTask]
LevelTaskInfo.DoneTask = function(self)
  self.evtOnTaskComplete:Invoke(self.levelName, self.streamingLevel)
  self:ClearTask()
end

-- Original source @LevelTaskInfo.lua, lines 43-62.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelTaskInfo][string:ClearTask]
LevelTaskInfo.ClearTask = function(self)
  if self.streamingLevel then
    if self.bIsLoad then
      self.streamingLevel.OnLevelShown:Remove(self.handler)
    else
      self.streamingLevel.OnLevelHidden:Remove(self.handler)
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
end

-- Original source @LevelTaskInfo.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LevelLoad.LevelTaskInfo][string:Destroy]
LevelTaskInfo.Destroy = function(self)
  self:ClearTask()
end

return LevelTaskInfo
