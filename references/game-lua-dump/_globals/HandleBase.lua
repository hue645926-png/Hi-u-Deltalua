-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @HandleBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HandleBase = {}

-- Original source @HandleBase.lua, lines 36-57.
-- First live path: PRIMARY._G[string:HandleBase][string:Ctor]
HandleBase.HandleBase_Ctor = function(self, handleKey, fLoadFinCallback, caller, ...)
  self.handleKey = handleKey
  self.objInsList = {}
  self._handleState = EHandleState.PendingCreate
  self._loadBatchId = nil
  self._bLoadOnly = false
  self.Events = {
    evtPendingInitFinished = LuaEvent:NewIns("PendingInitFinished")
  }
  self:AddLoadFinCallback(fLoadFinCallback, caller)
  self.extraParams = {
    ...
  }
  self.extraParams.n = select("#", ...)
  HandleBase.__HandleList__[self] = true
  HandleBase.__MapHandleKey2RunningHandle__[handleKey] = self
end

-- Original source @HandleBase.lua, lines 59-66.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:TryGetRunningHandleByKey]
HandleBase.BatchUIHandle_TryGetRunningHandleByKey = function(handleKey)
  local handle = HandleBase.__MapHandleKey2RunningHandle__[handleKey]
  if handle and handle._handleState == EHandleState.PendingCreate then
    return handle
  else
    return nil
  end
end

-- Original source @HandleBase.lua, lines 68-76.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:GetRunningKeys]
HandleBase.BatchUIHandle_GetRunningKeys = function()
  local keys = {}
  for key, handle in pairs(HandleBase.__MapHandleKey2RunningHandle__) do
    if handle and handle._handleState == EHandleState.PendingCreate then
      table.insert(keys, key)
    end
  end
  return keys
end

-- Original source @HandleBase.lua, lines 78-82.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:AddLoadFinCallback]
HandleBase.BatchUIHandle_AddLoadFinCallback = function(self, fLoadFinCallback, caller)
  if fLoadFinCallback then
    self.Events.evtPendingInitFinished:AddListener(fLoadFinCallback, caller)
  end
end

-- Original source @HandleBase.lua, lines 84-86.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:GetHandleState]
HandleBase.BatchUIHandle_GetHandleState = function(self)
  return self._handleState
end

-- Original source @HandleBase.lua, lines 91-95.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:AsyncLoadRes]
HandleBase.BatchUIHandle_AsyncLoadRes = function(self, bLoadOnly, bInitialHide)
  self._bLoadOnly = setdefault(bLoadOnly, false)
  self._bInitialHide = setdefault(bInitialHide, false)
  self._loadBatchId = self:AsyncLoadResOperation(self._bLoadOnly, self.OnLoadResFinished, self)
end

-- Original source @HandleBase.lua, lines 100-112.
-- First live path: PRIMARY._G[string:HandleBase][string:OnLoadResFinished]
HandleBase.HandleBase_OnLoadResFinished = function(self, mapPath2ResIns)
  self:_ReleaseTimer()
  if self._bLoadOnly then
    return
  end
  if self._handleState == EHandleState.PendingCreate then
    self.objInsList = self:CreateObjByResMapOperation(mapPath2ResIns)
    self:NotifyPendingInitFinished()
    self:ChangeHandleState(EHandleState.CreateFinish)
  else
    self:_CheckIsMuteOperation()
  end
end

-- Original source @HandleBase.lua, lines 115-123.
-- First live path: PRIMARY._G[string:HandleBase][string:CreateObjByResMapOperation]
HandleBase.HandleBase_CreateObjByResMapOperation = function(self, mapPath2ResIns)
  local objInsList = {}
  local objIns
  for path, loadedResIns in pairs(mapPath2ResIns) do
    objIns = self:CreateObjByLoadedRes(loadedResIns)
  end
  table.insert(objInsList, objIns)
  return objInsList
end

-- Original source @HandleBase.lua, lines 128-137.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:CreateObjByLoadedResMap]
HandleBase.BatchUIHandle_CreateObjByLoadedResMap = function(self, mapPath2LoadedRes)
  if self._uiHandleState == EHandleState.PendingCreate then
    self.objInsList = self:CreateObjByResMapOperation(mapPath2LoadedRes)
    self:NotifyPendingInitFinished()
    self:ChangeHandleState(EHandleState.CreateFinish)
  else
    self:_CheckIsMuteOperation()
  end
  return self.objInsList
end

-- Original source @HandleBase.lua, lines 139-158.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:ChangeHandleState]
HandleBase.BatchUIHandle_ChangeHandleState = function(self, handleState)
  if self._handleState ~= handleState then
    logframe("@@@[HandleBase]---------ChangeHandleState", self._handleState, handleState)
    if handleState == EHandleState.PendingCreate then
    elseif handleState == EHandleState.CreateFinish then
      self:OnPendingInitFinished()
    elseif handleState == EHandleState.PendingMute then
    elseif handleState == EHandleState.MuteFinish then
      self:OnMuteOperation()
    end
    if (handleState == EHandleState.CreateFinish or handleState == EHandleState.MuteFinish) and HandleBase.__HandleList__[self] then
      logframe("@@@[HandleBase]---------ChangeHandleState RemoveHandle", self, handleState)
      HandleBase.__HandleList__[self] = nil
    end
  end
  self._handleState = handleState
end

-- Original source @HandleBase.lua, lines 160-163.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:NotifyPendingInitFinished]
HandleBase.BatchUIHandle_NotifyPendingInitFinished = function(self)
  self.Events.evtPendingInitFinished:Invoke(self.objInsList)
  self.Events.evtPendingInitFinished:RemoveAllListener()
end

-- Original source @HandleBase.lua, lines 165-171.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:GetObjInsList]
HandleBase.BatchUIHandle_GetObjInsList = function(self)
  if self._handleState == EHandleState.CreateFinish then
    return self.objInsList
  else
    logframe("@@@[HandleBase]---------未创建完成")
  end
end

-- Original source @HandleBase.lua, lines 173-179.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:_CheckIsMuteOperation]
HandleBase.BatchUIHandle_CheckIsMuteOperation = function(self)
  if self._handleState == EHandleState.PendingMute then
    logframe("@@@[HandleBase]---------UIIns中断创建,仅加载")
    self.objInsList = nil
    self:ChangeHandleState(EHandleState.MuteFinish)
  end
end

-- Original source @HandleBase.lua, lines 181-196.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:CancelLoadProcess]
HandleBase.BatchUIHandle_CancelLoadProcess = function(self)
  self:_ReleaseTimer()
  if self._loadBatchId ~= nil then
    self:ChangeHandleState(EHandleState.PendingMute)
    local bCancel = Facade.ResourceManager:CancelLoadByBatchId(self._loadBatchId)
    if bCancel then
      self:OnCancelLoadProcess()
      self.objInsList = nil
      self:ChangeHandleState(EHandleState.MuteFinish)
    else
      self:_DontCreateObjWhenReady()
    end
  else
    self:_DontCreateObjWhenReady()
  end
end

-- Original source @HandleBase.lua, lines 198-200.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:CheckIsPendingCreate]
HandleBase.BatchUIHandle_CheckIsPendingCreate = function(self)
  return self._handleState == EHandleState.PendingCreate
end

-- Original source @HandleBase.lua, lines 207-208.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:OnMuteOperation]
HandleBase.BatchUIHandle_OnMuteOperation = function(self)
end

-- Original source @HandleBase.lua, lines 214-216.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:_DontCreateObjWhenReady]
HandleBase.BatchUIHandle_DontCreateObjWhenReady = function(self)
  self:ChangeHandleState(EHandleState.PendingMute)
end

-- Original source @HandleBase.lua, lines 218-220.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:Reuse]
HandleBase.BatchUIHandle_Reuse = function(self)
  HandleBase.__HandleList__[self] = true
end

-- Original source @HandleBase.lua, lines 222-225.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:Reset]
HandleBase.BatchUIHandle_Reset = function(self)
  self:_ReleaseTimer()
  self.objInsList = nil
end

-- Original source @HandleBase.lua, lines 227-237.
-- First live path: PRIMARY._G[string:HandleBase][string:Destroy]
HandleBase.HandleBase_Destroy = function(self)
  logwarning("@@@[HandleBase]---------Destroy", self)
  self:CancelLoadProcess()
  self.objInsList = nil
  if HandleBase.__HandleList__[self] then
    HandleBase.__HandleList__[self] = nil
  end
  if HandleBase.__MapHandleKey2RunningHandle__[self.handleKey] then
    HandleBase.__MapHandleKey2RunningHandle__[self.handleKey] = nil
  end
end

-- Original source @HandleBase.lua, lines 239-250.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:RemoveAllHandle]
HandleBase.BatchUIHandle_RemoveAllHandle = function()
  local insList = {}
  for handleIns, v in pairs(HandleBase.__HandleList__) do
    table.insert(insList, handleIns)
  end
  for i, handleIns in ipairs(insList) do
    HandleBase.__HandleList__[handleIns] = nil
    handleIns:Release()
  end
  HandleBase.__HandleList__ = {}
  HandleBase.__MapHandleKey2RunningHandle__ = setmetatable({}, weakmeta_value)
end

-- Original source @HandleBase.lua, lines 255-262.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:_InternalTaskTimer]
HandleBase.BatchUIHandle_InternalTaskTimer = function(self, timeOutTime, mapPath2ResIns)
  timeOutTime = setdefault(timeOutTime, DEFAULT_TIMEOUT_TIME)
  self:_ReleaseTimer()
  local mapPath2ResIns = mapPath2ResIns or {}
  self._timerHandler = Timer.DelayCall(timeOutTime, function(self)
    self:OnTaskTimeout(mapPath2ResIns)
  end, self)
end

-- Original source @HandleBase.lua, lines 264-269.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:_ReleaseTimer]
HandleBase.BatchUIHandle_ReleaseTimer = function(self)
  if self._timerHandler then
    Timer.CancelDelay(self._timerHandler)
    self._timerHandler = nil
  end
end

-- Original source @HandleBase.lua, lines 275-279.
-- First live path: PRIMARY._G[string:HandleBase][string:AsyncLoadResOperation]
HandleBase.HandleBase_AsyncLoadResOperation = function(self, bLoadOnly, fOnLoadBatchResFinished, caller)
  local loadBatchId
  logerror("[ Virtual Function ] You Must Override This Function")
  return loadBatchId
end

-- Original source @HandleBase.lua, lines 283-287.
-- First live path: PRIMARY._G[string:BatchUIHandle][string:CreateObjByLoadedRes]
HandleBase.BatchUIHandle_CreateObjByLoadedRes = function(self, loadedResIns)
  local objIns
  logerror("[ Virtual Function ] You Must Override This Function")
  return objIns
end

-- Original source @HandleBase.lua, lines 289-291.
-- First live path: PRIMARY._G[string:HandleBase][string:OnTaskTimeout]
HandleBase.HandleBase_OnTaskTimeout = function(self, ...)
  logerror("[ HandleBase]---------OnTaskTimeout", ...)
end

return HandleBase
