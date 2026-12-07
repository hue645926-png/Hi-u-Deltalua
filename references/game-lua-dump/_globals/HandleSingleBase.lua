-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @HandleSingleBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HandleSingleBase = {}

-- Original source @HandleSingleBase.lua, lines 20-23.
-- First live path: PRIMARY._G[string:HandleSingleBase][string:Ctor]
HandleSingleBase.HandleSingleBase_Ctor = function(self, handleKey, fLoadFinCallback, caller, ...)
  self.objIns = nil
  self._pendingDoList = {}
end

-- Original source @HandleSingleBase.lua, lines 30-36.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:CreateObjByLoadedRes]
HandleSingleBase.ReplaceUIHandle_CreateObjByLoadedRes = function(self, loadedResIns)
  local objIns = self:CreateObjByLoadedResOperation(loadedResIns)
  if self.objIns == nil then
    self.objIns = objIns
  end
  return objIns
end

-- Original source @HandleSingleBase.lua, lines 38-46.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:NotifyPendingInitFinished]
HandleSingleBase.ReplaceUIHandle_NotifyPendingInitFinished = function(self)
  if self.objIns == nil then
    self.objIns = self.objInsList[1]
  end
  if self.objIns then
    self.Events.evtPendingInitFinished:Invoke(self.objIns)
    self.Events.evtPendingInitFinished:RemoveAllListener()
  end
end

-- Original source @HandleSingleBase.lua, lines 48-50.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:OnPendingInitFinished]
HandleSingleBase.ReplaceUIHandle_OnPendingInitFinished = function(self)
  self:ExecPendingDoList()
end

-- Original source @HandleSingleBase.lua, lines 52-76.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:AddPendingDo]
HandleSingleBase.ReplaceUIHandle_AddPendingDo = function(self, funcname, ...)
  assertlog(type(funcname) == "string", "HandleSingleBase:AddPendingDo(funcname, ...) funcname must be string, please check")
  if self._handleState == EHandleState.PendingCreate then
    local bAdded, idx = self:IsPendingDoAdd(funcname)
    local pendingInfo = {
      funcName = funcname,
      params = {
        ...
      }
    }
    pendingInfo.params.n = select("#", ...)
    if bAdded then
      self._pendingDoList[idx] = pendingInfo
    else
      table.insert(self._pendingDoList, pendingInfo)
    end
    logframe("@@@[HandleSingleBase]---------add function [", funcname, "] to pending do list!!!")
  elseif self._handleState == EHandleState.CreateFinish then
    if self.objIns then
      self:_ExecPendingDoFunc(funcname, {
        ...
      })
    else
      logframe("@@@[HandleSingleBase]---------AddPendingDo but objIns isnt ready!!!cancel and check logic")
    end
  else
    logframe("@@@[HandleSingleBase]---------can not add function [", funcname, "] to Mute Handle!!!")
  end
end

-- Original source @HandleSingleBase.lua, lines 78-84.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:RemovePendingDo]
HandleSingleBase.ReplaceUIHandle_RemovePendingDo = function(self, funcname)
  local bAdded, idx = self:IsPendingDoAdd(funcname)
  if bAdded then
    table.remove(self._pendingDoList, idx)
    logframe("@@@[HandleSingleBase]---------remove [", funcname, "] from pending do list!!!")
  end
end

-- Original source @HandleSingleBase.lua, lines 86-92.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:IsPendingDoAdd]
HandleSingleBase.ReplaceUIHandle_IsPendingDoAdd = function(self, funcname)
  for idx, pendingInfo in ipairs(self._pendingDoList) do
    if pendingInfo.funcName == funcname then
      return true, idx
    end
  end
end

-- Original source @HandleSingleBase.lua, lines 94-108.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:ExecPendingDoList]
HandleSingleBase.ReplaceUIHandle_ExecPendingDoList = function(self)
  if self._handleState == EHandleState.CreateFinish then
    if self.objIns then
      if next(self._pendingDoList) then
        for idx, pendingInfo in ipairs(self._pendingDoList) do
          self:_ExecPendingDoFunc(pendingInfo.funcName, pendingInfo.params)
        end
      end
    else
      local uiSettings = UITable[self.UINavID]
      logerror("@@@[HandleSingleBase]---------ExecPendingDoList but objIns isnt ready!!!cancel and check logic", uiSettings.BPPath)
    end
    self._pendingDoList = {}
  end
end

-- Original source @HandleSingleBase.lua, lines 110-123.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:_ExecPendingDoFunc]
HandleSingleBase.ReplaceUIHandle_ExecPendingDoFunc = function(self, funcname, params)
  if self.objIns then
    if self.objIns[funcname] then
      safecall(self.objIns[funcname], self.objIns, unpack(params, 1, params.n))
      logframe("@@@[HandleSingleBase]---------exec function", self.objIns, funcname, "in pending do list!!!")
    else
      logframe("@@@[HandleSingleBase]---------pending do func [", funcname, "] isnt exist!!!")
    end
  else
    self._handleState = EHandleState.PendingCreate
    logframe("@@@[HandleSingleBase]---------pending do func but objIns isnt ready!!!, try reload")
    self:AsyncLoadRes(false, false)
  end
end

-- Original source @HandleSingleBase.lua, lines 125-134.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:OnMuteOperation]
HandleSingleBase.ReplaceUIHandle_OnMuteOperation = function(self)
  local batch = Facade.ResourceManager:GetBatchByBatchId(self._loadBatchId)
  if batch and batch.mapPath2Idx then
    for path, _ in pairs(batch.mapPath2Idx) do
      logwarning("@@@[HandleSingleBase]---------objIns中断创建,仅加载:", path)
    end
  end
  self.objIns = nil
  self._pendingDoList = {}
end

-- Original source @HandleSingleBase.lua, lines 137-146.
-- First live path: PRIMARY._G[string:SingleUIHandle][string:OnCancelLoadProcess]
HandleSingleBase.SingleUIHandle_OnCancelLoadProcess = function(self)
  local batch = Facade.ResourceManager:GetBatchByBatchId(self._loadBatchId)
  if batch and batch.mapPath2Idx then
    for path, _ in pairs(batch.mapPath2Idx) do
      logwarning("@@@[HandleSingleBase]---------objIns中断加载,已取消:", path)
    end
  end
  self.objIns = nil
  self._pendingDoList = {}
end

-- Original source @HandleSingleBase.lua, lines 148-151.
-- First live path: PRIMARY._G[string:ReplaceUIHandle][string:Reset]
HandleSingleBase.ReplaceUIHandle_Reset = function(self)
  self.objIns = nil
  self.objInsList = nil
end

-- Original source @HandleSingleBase.lua, lines 153-155.
-- First live path: PRIMARY._G[string:HandleSingleBase][string:Destroy]
HandleSingleBase.HandleSingleBase_Destroy = function(self)
  self.objIns = nil
end

-- Original source @HandleSingleBase.lua, lines 162-166.
-- First live path: PRIMARY._G[string:HandleSingleBase][string:CreateObjByLoadedResOperation]
HandleSingleBase.HandleSingleBase_CreateObjByLoadedResOperation = function(self, loadedResIns)
  local objIns
  logerror("[ Virtual Function ] You Must Override This Function")
  return objIns
end

return HandleSingleBase
