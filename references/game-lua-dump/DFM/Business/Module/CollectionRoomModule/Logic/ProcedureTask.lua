-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask
-- Debug sources: @ProcedureTask.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProcedureTask = {}

-- Original source @ProcedureTask.lua, lines 18-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:Ctor]
ProcedureTask.Ctor = function(self, param)
  self.eType = param.eType
  self.bRunning = false
  self.bCompleted = false
  self.needStartFunc = param.needStartFunc
  self.startFunc = param.startFunc
  self.timeOutSecs = param.timeOutSecs
  self.timer = nil
  self.parentProcedures = {}
end

-- Original source @ProcedureTask.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:AddParentProcedure]
ProcedureTask.AddParentProcedure = function(self, procedure)
  table.insert(self.parentProcedures, procedure)
end

-- Original source @ProcedureTask.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:RemoveParentProcedure]
ProcedureTask.RemoveParentProcedure = function(self, procedure)
  table.removebyvalue(self.parentProcedures, procedure)
end

-- Original source @ProcedureTask.lua, lines 38-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:Start]
ProcedureTask.Start = function(self)
  if self.bRunning then
    return
  end
  logerror(string.format("ProcedureTask:Start[ProcedureTaskType=%s]", ProcedureTaskType2Name[self.eType]))
  self.bRunning = true
  self.bCompleted = false
  trycall(self.startFunc, function()
    self:_Complete()
  end)
  if self.timeOutSecs then
    self.timer = Timer.DelayCall(self.timeOutSecs, self._Timeout, self)
  end
end

-- Original source @ProcedureTask.lua, lines 53-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:TryStop]
ProcedureTask.TryStop = function(self, fromProcedure)
  if not self.bRunning then
    return
  end
  if #self.parentProcedures == 1 and self.parentProcedures[1] == fromProcedure then
    self:_Stop()
  end
end

-- Original source @ProcedureTask.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:IsRunning]
ProcedureTask.IsRunning = function(self)
  return self.bRunning
end

-- Original source @ProcedureTask.lua, lines 66-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:NeedStart]
ProcedureTask.NeedStart = function(self)
  if type(self.needStartFunc) == "function" then
    local _, res = trycall(self.needStartFunc)
    logerror(string.format("ProcedureTask:NeedStart[ProcedureTaskType=%s] res=%s", ProcedureTaskType2Name[self.eType], res and "true" or "false"))
    return res and true or false
  end
  logerror(string.format("ProcedureTask:NeedStart[ProcedureTaskType=%s] res=%s", ProcedureTaskType2Name[self.eType], self.needStartFunc and "true" or "false"))
  return self.needStartFunc and true or false
end

-- Original source @ProcedureTask.lua, lines 76-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:_End]
ProcedureTask.End = function(self, reason)
  logerror(string.format("ProcedureTask:_End[ProcedureTaskType=%s] bRunning=%s EndReason=%s", ProcedureTaskType2Name[self.eType], self.bRunning and "true" or "false", ProcedureTaskEndReason2Name[reason]))
  if reason == EProcedureTaskEndReason.Complete then
    self.bCompleted = true
    if self.extraCallback then
      self.extraCallback()
      self.extraCallback = nil
    end
  end
  if not self.bRunning then
    return
  end
  self.bRunning = false
  if self.timer then
    Timer.CancelDelay(self.timer)
    self.timer = nil
  end
  for _, procedure in ipairs(self.parentProcedures) do
    procedure:OnTaskEnd(self, reason)
  end
end

-- Original source @ProcedureTask.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:_Complete]
ProcedureTask.Complete = function(self)
  self:_End(EProcedureTaskEndReason.Complete)
end

-- Original source @ProcedureTask.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:_Stop]
ProcedureTask.Stop = function(self)
  self:_End(EProcedureTaskEndReason.Stop)
end

-- Original source @ProcedureTask.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.ProcedureTask][string:_Timeout]
ProcedureTask.Timeout = function(self)
  self:_End(EProcedureTaskEndReason.Timeout)
end

return ProcedureTask
