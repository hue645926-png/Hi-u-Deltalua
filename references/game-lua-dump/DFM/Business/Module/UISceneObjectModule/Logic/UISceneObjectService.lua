-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService
-- Debug sources: @UISceneObjectService.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISceneObjectService = {}

-- Original source @UISceneObjectService.lua, lines 10-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:Ctor]
UISceneObjectService.Ctor = function(self, socket)
  self._socket = socket
  self._taskID = 0
  self._state = EUISceneObjectState.Idle
  self._processors = {}
  self._param = nil
  self._lastParam = nil
end

-- Original source @UISceneObjectService.lua, lines 19-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:Destroy]
UISceneObjectService.Destroy = function(self)
  for _, value in ipairs(self._processors) do
    value:Revoke()
    value:Release()
  end
  self._taskID = 0
  self._processors = nil
end

-- Original source @UISceneObjectService.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:ResetParam]
UISceneObjectService.ResetParam = function(self)
  self._param = nil
  self._lastParam = nil
end

-- Original source @UISceneObjectService.lua, lines 34-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:Process]
UISceneObjectService.Process = function(self, bInvoke, param)
  local state = self:_InternalRedirectState(bInvoke, param)
  self:_InternalProcessPrepare(state)
  self._lastParam = self._param
  self._param = param
  if state == EUISceneObjectState.Idle then
    return
  end
  self:_InternalSetState(state)
  self:_InternalProcess()
end

-- Original source @UISceneObjectService.lua, lines 48-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:ProcessFinish]
UISceneObjectService.ProcessFinish = function(self, processor)
  self:_InternalOnProcessorFinished(processor)
  if self._state == EUISceneObjectState.Idle then
    return
  end
  self:_InternalInvoke()
end

-- Original source @UISceneObjectService.lua, lines 58-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:BindProcessor]
UISceneObjectService.BindProcessor = function(self, cls)
  local id = #self._processors + 1
  local processor = cls:NewIns()
  self._processors[id] = processor
  processor:SetID(id)
  processor:SetService(self)
end

-- Original source @UISceneObjectService.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:GetParam]
UISceneObjectService.GetParam = function(self)
  return self._param
end

-- Original source @UISceneObjectService.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:GetLastParam]
UISceneObjectService.GetLastParam = function(self)
  return self._lastParam
end

-- Original source @UISceneObjectService.lua, lines 74-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalProcessPrepare]
UISceneObjectService.InternalProcessPrepare = function(self, waitState)
  if waitState == EUISceneObjectState.Invoking then
    self:_InternalRevoke()
  end
end

-- Original source @UISceneObjectService.lua, lines 80-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalProcess]
UISceneObjectService.InternalProcess = function(self)
  if self._state == EUISceneObjectState.Invoking then
    self:_InternalInvokePrepare()
    self:_InternalInvoke()
  elseif self._state == EUISceneObjectState.Revoking then
    self:_InternalRevoke()
  end
end

-- Original source @UISceneObjectService.lua, lines 89-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalInvokePrepare]
UISceneObjectService.InternalInvokePrepare = function(self)
  self:_InternalSetTaskID()
  for _, value in ipairs(self._processors) do
    value:SetTaskID(self._taskID)
    value:SetState(EUISceneObjectState.WaitInvoke)
  end
end

-- Original source @UISceneObjectService.lua, lines 97-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalInvoke]
UISceneObjectService.InternalInvoke = function(self)
  local finished = true
  for _, value in ipairs(self._processors) do
    local invokeState = EUISceneObjectInvokeState.Finish
    local state = value:GetState()
    if state == EUISceneObjectState.WaitInvoke then
      invokeState = value:Invoke()
    end
    if invokeState == EUISceneObjectInvokeState.Finish then
      self:_InternalOnProcessorFinished(value)
    elseif invokeState == EUISceneObjectInvokeState.WaitFinish then
      finished = false
      return
    end
  end
  if finished then
    self:_InternalFinishTask()
  end
end

-- Original source @UISceneObjectService.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalOnProcessorFinished]
UISceneObjectService.InternalOnProcessorFinished = function(self, processor)
  if isinvalid(processor) then
    return
  end
  processor:SetState(EUISceneObjectState.Idle)
end

-- Original source @UISceneObjectService.lua, lines 126-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalFinishTask]
UISceneObjectService.InternalFinishTask = function(self)
  self:_InternalSetState(EUISceneObjectState.Idle)
  Module.UISceneObject.Config.Events.evtUISceneObjectServiceTaskFinish:Invoke()
end

-- Original source @UISceneObjectService.lua, lines 131-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalRevoke]
UISceneObjectService.InternalRevoke = function(self)
  if self._processors == nil then
    logerror("[UISceneObjectService] _InternalRevoke, processors is null.")
    return
  end
  for _, value in ipairs(self._processors) do
    value:SetState(self._state)
    value:Revoke()
  end
  self:_InternalSetState(EUISceneObjectState.Idle)
end

-- Original source @UISceneObjectService.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalSetState]
UISceneObjectService.InternalSetState = function(self, state)
  self._state = state
end

-- Original source @UISceneObjectService.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalSetTaskID]
UISceneObjectService.InternalSetTaskID = function(self)
  self._taskID = self._taskID + 1
end

-- Original source @UISceneObjectService.lua, lines 153-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.UISceneObjectModule.Logic.UISceneObjectService][string:_InternalRedirectState]
UISceneObjectService.InternalRedirectState = function(self, bInvoke, param)
  if not bInvoke or param == nil then
    return EUISceneObjectState.Revoking
  end
  if self._param == nil then
    return EUISceneObjectState.Invoking
  end
  if self._param:Equal(param) then
    return EUISceneObjectState.Idle
  end
  return EUISceneObjectState.Invoking
end

return UISceneObjectService
