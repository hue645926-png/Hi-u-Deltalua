-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Logic.Procedure
-- Debug sources: @Procedure.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Procedure = {}

-- Original source @Procedure.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.Procedure][string:Ctor].<upvalue:getField>
Procedure.Ctor = function()
  return Module.CollectionRoom.Field
end

-- Original source @Procedure.lua, lines 12-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.Procedure][string:Ctor]
Procedure.Ctor__L12_28 = function(self, param, callback, params)
  self.eType = param.eType
  self.steps = {}
  self.callback = callback
  self.params = params
  self.runningStep = 0
  self.runningTasks = {}
  for _, taskParams in ipairs(param.steps) do
    local step = {}
    table.insert(self.steps, step)
    for _, taskParam in ipairs(taskParams) do
      table.insert(step, getField():GetOrCreateTask(taskParam, self))
    end
  end
end

-- Original source @Procedure.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.Procedure][string:TryStart]
Procedure.TryStart = function(self)
  logerror(string.format("Procedure:TryStart[ProcedureType=%s]", ProcedureType2Name[self.eType]))
  if self:IsRunning() then
    return
  end
  self:_TryContinue()
end

-- Original source @Procedure.lua, lines 38-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.Procedure][string:Stop]
Procedure.Stop = function(self)
  if not self:IsRunning() then
    return
  end
  logerror(string.format("Procedure:Stop[ProcedureType=%s]", ProcedureType2Name[self.eType]))
  for _, task in ipairs(self.runningTasks) do
    task:TryStop(self)
  end
  self.runningStep = 0
  self.runningTasks = {}
end

-- Original source @Procedure.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.Procedure][string:IsRunning]
Procedure.IsRunning = function(self)
  return self.runningStep ~= 0
end

-- Original source @Procedure.lua, lines 54-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.Procedure][string:OnTaskEnd]
Procedure.OnTaskEnd = function(self, inTask, reason)
  if not self:IsRunning() or reason == EProcedureTaskEndReason.Stop then
    return
  end
  local idx = table.indexof(self.runningTasks, inTask)
  if idx == 0 then
    return
  end
  table.remove(self.runningTasks, idx)
  logerror(string.format("Procedure:OnTaskEnd[ProcedureType=%s] RunningStep=%d RunningTasks=%s", ProcedureType2Name[self.eType], self.runningStep, self:_PrintRunningTasks()))
  if #self.runningTasks == 0 then
    self:_TryContinue()
  end
end

-- Original source @Procedure.lua, lines 69-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.Procedure][string:_TryContinue]
Procedure.TryContinue = function(self)
  for idx = self.runningStep + 1, #self.steps do
    if self:_TryStartStep(idx) then
      self.runningStep = idx
      logerror(string.format("Procedure:_TryContinue[ProcedureType=%s] start RunningStep=%d RunningTasks=%s", ProcedureType2Name[self.eType], self.runningStep, self:_PrintRunningTasks()))
      return
    end
  end
  self.runningStep = 0
  logerror(string.format("Procedure:_TryContinue[ProcedureType=%s] procedure end, execute callback", ProcedureType2Name[self.eType]))
  if self.callback then
    trycall(self.callback, table.unpack(self.params))
  end
end

-- Original source @Procedure.lua, lines 84-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.Procedure][string:_TryStartStep]
Procedure.TryStartStep = function(self, idx)
  self.runningTasks = {}
  for _, task in ipairs(self.steps[idx]) do
    if task:IsRunning() then
      table.insert(self.runningTasks, task)
    elseif task:NeedStart() then
      task:Start()
      if task:NeedStart() then
        table.insert(self.runningTasks, task)
      end
    end
  end
  return #self.runningTasks > 0
end

-- Original source @Procedure.lua, lines 100-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.Procedure][string:_PrintRunningTasks]
Procedure.PrintRunningTasks = function(self)
  local runningTasks = {}
  for _, task in ipairs(self.runningTasks) do
    table.insert(runningTasks, ProcedureTaskType2Name[task.eType])
  end
  return table.concat(runningTasks, ",")
end

return Procedure
