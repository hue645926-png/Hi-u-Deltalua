-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaEvent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaEvent = {}

-- Original source @LuaEvent.lua, lines 37-63.
-- First live path: PRIMARY._G[string:LuaEvent][string:CreateHandle]
LuaEvent.LuaEvent_CreateHandle = function(func, caller, bFollowEnableStatus, evt)
  handleId = handleId + 1
  bFollowEnableStatus = setdefault(bFollowEnableStatus, false)
  local bAnonymous = caller == nil and true or false
  if bAnonymous and bFollowEnableStatus then
    bFollowEnableStatus = false
    logwarning("[ LuaEvent Follow Caller Enable Status ] 匿名方法必须关闭 bFollowEnableStatus:", bFollowEnableStatus)
  end
  local callerTable = setmetatable({}, weakmeta)
  callerTable[1] = caller
  local handle = {
    func = func,
    id = handleId,
    bPendingRemove = false,
    bAnonymous = bAnonymous,
    caller = callerTable,
    evtName = evt.EvtName,
    debugInfo = nil,
    enabled = true,
    bFollowEnableStatus = bFollowEnableStatus
  }
  evt:_UniqueRegistry(func, caller, handleId)
  return handle
end

-- Original source @LuaEvent.lua, lines 66-69.
-- First live path: PRIMARY._G[string:LuaEvent][string:GenLuaEventId]
LuaEvent.LuaEvent_GenLuaEventId = function()
  LuaEventIdSeed = LuaEventIdSeed + 1
  return LuaEventIdSeed
end

-- Original source @LuaEvent.lua, lines 75-96.
-- First live path: PRIMARY._G[string:LuaEvent][string:Ctor]
LuaEvent.LuaEvent_Ctor = function(self, EvtName, bMulticast, bTryCall)
  bMulticast = setdefault(bMulticast, true)
  bTryCall = setdefault(bTryCall, false)
  self._debugTable = {}
  self._listeners = {}
  self._pendingListeners = {}
  self._bInvoking = false
  self._bExec = false
  self._bOwnerAlive = true
  self._bMulticast = bMulticast
  self._boundListener = nil
  self._bTryCall = bTryCall
  self._registry_map_ = setmetatable({}, weakmeta_key)
  self.EvtGid = LuaEvent.GenLuaEventId()
  self.EvtName = EvtName
end

-- Original source @LuaEvent.lua, lines 101-104.
-- First live path: PRIMARY._G[string:LuaEvent][string:Activate]
LuaEvent.LuaEvent_Activate = function(self, ...)
  self._bOwnerAlive = true
  ReObject.Activate(self, ...)
end

-- Original source @LuaEvent.lua, lines 106-109.
-- First live path: PRIMARY._G[string:LuaEvent][string:Deactivate]
LuaEvent.LuaEvent_Deactivate = function(self)
  self._bOwnerAlive = false
  ReObject.Deactivate(self)
end

-- Original source @LuaEvent.lua, lines 114-118.
-- First live path: PRIMARY._G[string:LuaEvent][string:_UniqueRegistry]
LuaEvent.LuaEvent_UniqueRegistry = function(self, listenerFunc, caller, handleId)
  declare_if_nil(self._registry_map_, listenerFunc, setmetatable({}, weakmeta_key))
  caller = setdefault(caller, "Anonymous")
  self._registry_map_[listenerFunc][caller] = handleId
end

-- Original source @LuaEvent.lua, lines 120-134.
-- First live path: PRIMARY._G[string:LuaEvent][string:_CheckRegistry]
LuaEvent.LuaEvent_CheckRegistry = function(self, listenerFunc, caller)
  caller = setdefault(caller, "Anonymous")
  local bResult = false
  if self._registry_map_[listenerFunc] then
    local id = self._registry_map_[listenerFunc][caller]
    if id then
      bResult = true
      return bResult, id
    else
      return bResult, 0
    end
  else
    return bResult, 0
  end
end

-- Original source @LuaEvent.lua, lines 141-149.
-- First live path: PRIMARY._G[string:LuaEvent][string:Bind]
LuaEvent.LuaEvent_Bind = function(self, listenerFunc, caller, bFollowEnableStatus)
  if self._bOwnerAlive then
    local id, handle = self:_Bind(listenerFunc, caller, bFollowEnableStatus)
    return id, handle
  else
    logframe("LuaEvent[", self.EvtName, "] has been destroy by owner")
    return 0, nil
  end
end

-- Original source @LuaEvent.lua, lines 153-165.
-- First live path: PRIMARY._G[string:LuaEvent][string:_Bind]
LuaEvent.LuaEvent_Bind__L153_165 = function(self, listenerFunc, caller, bFollowEnableStatus)
  if self._bMulticast == true then
    logframe("LuaEvent[", self.EvtName, "]  is multicast mode, please use AddListener()")
    return 0
  end
  if type(listenerFunc) ~= GlobalStr.FUNCTION then
    logframe("LuaEvent[", self.EvtName, "]  Listener function 【" .. listenerFunc .. "】 is not a function, type of ", type(listenerFunc))
    return 0
  end
  local handle = LuaEvent.CreateHandle(listenerFunc, caller, bFollowEnableStatus, self)
  self._boundListener = handle
  return handle.id, handle
end

-- Original source @LuaEvent.lua, lines 169-182.
-- First live path: PRIMARY._G[string:LuaEvent][string:Unbind]
LuaEvent.LuaEvent_Unbind = function(self, listenerFunc, caller)
  if self._bMulticast == true then
    logframe("LuaEvent[", self.EvtName, "]  is multicast mode, please use RemoveListener() ")
    return
  end
  if self._bOwnerAlive then
    local bBound, id = self:IsBound(listenerFunc, caller)
    if bBound then
      self:_TrueRemove(id)
    end
  else
    logframe("LuaEvent[", self.EvtName, "]  has been destroy by owner")
  end
end

-- Original source @LuaEvent.lua, lines 185-195.
-- First live path: PRIMARY._G[string:LuaEvent][string:UnbindByHandle]
LuaEvent.LuaEvent_UnbindByHandle = function(self, id)
  if self._bMulticast == true then
    logframe("LuaEvent[", self.EvtName, "]  is multicast mode, please use RemoveListener() ")
    return
  end
  if self._bOwnerAlive then
    self:_TrueRemove(id)
  else
    logframe("LuaEvent[", self.EvtName, "]  has been destroy by owner")
  end
end

-- Original source @LuaEvent.lua, lines 199-216.
-- First live path: PRIMARY._G[string:LuaEvent][string:IsBound]
LuaEvent.LuaEvent_IsBound = function(self, listenerFunc, caller)
  if self._bMulticast == true then
    logframe("LuaEvent[", self.EvtName, "]  is multicast mode, please use IsListenerAdded() ")
    return false, 0
  end
  local bResult, id = self:_CheckRegistry(listenerFunc, caller)
  return bResult, id
end

-- Original source @LuaEvent.lua, lines 218-220.
-- First live path: PRIMARY._G[string:LuaEvent][string:HasAnyBound]
LuaEvent.LuaEvent_HasAnyBound = function(self)
  return self._boundListener ~= nil
end

-- Original source @LuaEvent.lua, lines 226-234.
-- First live path: PRIMARY._G[string:LuaEvent][string:AddListener]
LuaEvent.LuaEvent_AddListener = function(self, listenerFunc, caller, bFollowEnableStatus)
  if self._bOwnerAlive then
    local handleId, handle = self:_AddListener(listenerFunc, caller, bFollowEnableStatus)
    return handleId, handle
  else
    logframe("LuaEvent[", self.EvtName, "]  has been destroy by owner")
    return 0, nil
  end
end

-- Original source @LuaEvent.lua, lines 238-259.
-- First live path: PRIMARY._G[string:LuaEvent][string:_AddListener]
LuaEvent.LuaEvent_AddListener__L238_259 = function(self, listenerFunc, caller, bFollowEnableStatus)
  if self._bMulticast ~= true then
    logframe("LuaEvent[", self.EvtName, "]  isnt multicast mode, please use Bind() ")
    return 0, nil
  end
  if type(listenerFunc) ~= GlobalStr.FUNCTION then
    logframe("LuaEvent[", self.EvtName, "] Listener function 【" .. listenerFunc .. "】 is not a function, type of ", type(listenerFunc))
    return 0, nil
  end
  if not self:IsListenerAdded(listenerFunc, caller) then
    local handle = LuaEvent.CreateHandle(listenerFunc, caller, bFollowEnableStatus, self)
    if not self._bInvoking then
      self._listeners[handle.id] = handle
    else
      self._pendingListeners[handle.id] = handle
    end
    return handle.id, handle
  else
    logframe("LuaEvent[", self.EvtName, "] add repeated!!! ")
  end
  return 0, nil
end

-- Original source @LuaEvent.lua, lines 263-274.
-- First live path: PRIMARY._G[string:LuaEvent][string:RemoveListener]
LuaEvent.LuaEvent_RemoveListener = function(self, listenerFunc, caller)
  if self._bMulticast ~= true then
    logframe("LuaEvent[", self.EvtName, "]  isnt multicast mode, please use Unbind() ")
    return
  end
  if self._bOwnerAlive then
    local id = self:FindListenerHandleId(listenerFunc, caller)
    self:_TrueRemove(id)
  else
    logframe("LuaEvent[", self.EvtName, "]  has been destroy by owner")
  end
end

-- Original source @LuaEvent.lua, lines 277-287.
-- First live path: PRIMARY._G[string:LuaEvent][string:RemoveListenerByHandle]
LuaEvent.LuaEvent_RemoveListenerByHandle = function(self, id)
  if self._bMulticast ~= true then
    logframe("LuaEvent[", self.EvtName, "]  isnt multicast mode, please use Unbind() ")
    return
  end
  if self._bOwnerAlive then
    self:_TrueRemove(id)
  else
    logframe("LuaEvent[", self.EvtName, "]  has been destroy by owner")
  end
end

-- Original source @LuaEvent.lua, lines 291-294.
-- First live path: PRIMARY._G[string:LuaEvent][string:IsListenerAdded]
LuaEvent.LuaEvent_IsListenerAdded = function(self, listenerFunc, caller)
  local id = self:FindListenerHandleId(listenerFunc, caller)
  return 0 < id and true or false
end

-- Original source @LuaEvent.lua, lines 296-300.
-- First live path: PRIMARY._G[string:LuaEvent][string:HasAnyListener]
LuaEvent.LuaEvent_HasAnyListener = function(self)
  return next(self._listeners) ~= nil
end

-- Original source @LuaEvent.lua, lines 304-332.
-- First live path: PRIMARY._G[string:LuaEvent][string:FindListenerHandleId]
LuaEvent.LuaEvent_FindListenerHandleId = function(self, listenerFunc, caller)
  if self._bMulticast ~= true then
    logframe("LuaEvent[", self.EvtName, "]  is multicast mode, please use IsBound() ")
    return 0
  end
  local bResult, id = self:_CheckRegistry(listenerFunc, caller)
  return bResult and id or 0
end

-- Original source @LuaEvent.lua, lines 335-347.
-- First live path: PRIMARY._G[string:LuaEvent][string:GetHandleInfoByHandle]
LuaEvent.LuaEvent_GetHandleInfoByHandle = function(self, id)
  if self._bOwnerAlive then
    if self._bMulticast == true then
      if self._listeners[id] then
        return self._listeners[id]
      end
    else
      return self._boundListener
    end
  else
    logframe("LuaEvent[", self.EvtName, "]  has been destroy by owner")
  end
end

-- Original source @LuaEvent.lua, lines 349-354.
-- First live path: PRIMARY._G[string:LuaEvent][string:SetHandleEnable]
LuaEvent.LuaEvent_SetHandleEnable = function(self, id, enabled)
  local handle = self:GetHandleInfoByHandle(id)
  if handle then
    handle.enabled = enabled
  end
end

-- Original source @LuaEvent.lua, lines 356-361.
-- First live path: PRIMARY._G[string:LuaEvent][string:SetHandleIsFollowEnableStatus]
LuaEvent.LuaEvent_SetHandleIsFollowEnableStatus = function(self, id, bFollowEnableStatus)
  local handle = self:GetHandleInfoByHandle(id)
  if handle then
    handle.bFollowEnableStatus = bFollowEnableStatus
  end
end

-- Original source @LuaEvent.lua, lines 363-397.
-- First live path: PRIMARY._G[string:LuaEvent][string:_TrueRemove]
LuaEvent.LuaEvent_TrueRemove = function(self, id)
  if self._bMulticast == true then
    if not self._bInvoking then
      local handle = self._listeners[id]
      if handle then
        local state = handle.caller[1]
        local func = handle.func
        self:_UniqueRegistry(func, state, nil)
        self._listeners[id] = nil
      else
        logwarning("Multicast LuaEvent[", self.EvtName, "]  doesnt have specify listener, id:", id)
      end
    else
      self._pendingListeners[id] = nil
      if self._listeners[id] then
        self._listeners[id].bPendingRemove = true
        self._pendingListeners[id] = self._listeners[id]
      else
        logwarning("Multicast LuaEvent[", self.EvtName, "]  doesnt have specify listener, id:", id)
      end
    end
  else
    local handle = self._boundListener
    if handle and handle.id == id then
      local state = handle.caller[1]
      local func = handle.func
      self:_UniqueRegistry(func, state, nil)
      self._boundListener = nil
    else
      logwarning("Unicast LuaEvent[", self.EvtName, "]  doesnt have any listener")
    end
  end
end

-- Original source @LuaEvent.lua, lines 403-468.
-- First live path: PRIMARY._G[string:LuaEvent][string:Invoke]
LuaEvent.LuaEvent_Invoke = function(self, ...)
  if self._bOwnerAlive then
    self._bInvoking = true
    if self._bMulticast == true then
      for id, handle in pairs(self._listeners) do
        if handle and handle.enabled then
          local state = handle.caller[1]
          local func = handle.func
          if state and not hasdestroy(state) then
            self:_TryInvoke(handle, func, state, ...)
          elseif not handle.bAnonymous then
            self._pendingListeners[id] = nil
            handle.bPendingRemove = true
            self._pendingListeners[id] = handle
          elseif self._bTryCall == true then
            trycall(func, ...)
          else
            func(...)
          end
        end
      end
    elseif self._boundListener and self._boundListener.enabled then
      local state = self._boundListener.caller[1]
      local func = self._boundListener.func
      if state and not hasdestroy(state) then
        return self:_TryInvoke(self._boundListener, func, state, ...)
      elseif not self._boundListener.bAnonymous then
        self._boundListener.bPendingRemove = true
      elseif self._bTryCall == true then
        return trycall(func, ...)
      else
        return func(...)
      end
    end
    self._bInvoking = false
    self._bExec = true
    if not hasdestroy(self) then
      self:_ClearPendingList()
    end
  else
    logframe("Invoke(), Lua Event has been destroy by owner")
  end
end

-- Original source @LuaEvent.lua, lines 471-486.
-- First live path: PRIMARY._G[string:LuaEvent][string:_TryInvoke]
LuaEvent.LuaEvent_TryInvoke = function(self, handle, func, state, ...)
  local bListenerInvoke = true
  if handle.bFollowEnableStatus and state.GetEnable then
    bListenerInvoke = state:GetEnable()
    loginfo("[ LuaEvent Follow Caller Enable Status ] bFollowEnableStatus == true, bListenerInvoke:", state._cname, bListenerInvoke)
  end
  if bListenerInvoke then
    if self._bTryCall == true then
      return trycall(func, state, ...)
    else
      return func(state, ...)
    end
  end
end

-- Original source @LuaEvent.lua, lines 488-513.
-- First live path: PRIMARY._G[string:LuaEvent][string:_ClearPendingList]
LuaEvent.LuaEvent_ClearPendingList = function(self)
  if self._bMulticast == true then
    for id, handle in pairs(self._pendingListeners) do
      if handle then
        if handle.bPendingRemove then
          local state = handle.caller[1]
          local func = handle.func
          self:_UniqueRegistry(func, state, nil)
          self._listeners[id] = nil
        else
          self._listeners[id] = handle
        end
      end
    end
  elseif self._boundListener and self._boundListener.bPendingRemove then
    local state = self._boundListener.caller[1]
    local func = self._boundListener.func
    self:_UniqueRegistry(func, state, nil)
    self._boundListener = nil
  end
  self._pendingListeners = {}
end

-- Original source @LuaEvent.lua, lines 515-549.
-- First live path: PRIMARY._G[string:LuaEvent][string:Destroy]
LuaEvent.LuaEvent_Destroy = function(self)
  self._bOwnerAlive = false
  for id, handle in pairs(self._listeners) do
    if handle then
      local func = handle.func
      local caller = handle.caller[1]
      if caller then
        if type(caller) == GlobalStr.TABLE then
          logframe("dump:", self._cname, self.EvtName, self.EvtGid, "isnt removed", func, caller, caller._cname, handle.bFollowEnableStatus)
        else
          logframe("dump:", self._cname, self.EvtName, self.EvtGid, "isnt removed", func, handle.bFollowEnableStatus)
        end
      else
        logframe("dump:", self._cname, self.EvtName, self.EvtGid, "isnt removed, static", func, handle.bFollowEnableStatus)
      end
    end
  end
  self._listeners = {}
  self._pendingListeners = {}
  if self._boundListener then
    local func = self._boundListener.func
    local caller = self._boundListener.caller[1]
    if type(caller) == GlobalStr.TABLE then
      logframe("dump:", self._cname, self.EvtName, self.EvtGid, "isnt Unbind", func, caller, caller._cname, self._boundListener.bFollowEnableStatus)
    else
      logframe("dump:", self._cname, self.EvtName, self.EvtGid, "isnt Unbind", func, self._boundListener.bFollowEnableStatus)
    end
  end
  self._boundListener = nil
  self._registry_map_ = setmetatable({}, weakmeta_key)
end

-- Original source @LuaEvent.lua, lines 551-553.
-- First live path: PRIMARY._G[string:LuaEvent][string:IsOwnerAlive]
LuaEvent.LuaEvent_IsOwnerAlive = function(self)
  return self._bOwnerAlive
end

-- Original source @LuaEvent.lua, lines 555-557.
-- First live path: PRIMARY._G[string:LuaEvent][string:IsMulticast]
LuaEvent.LuaEvent_IsMulticast = function(self)
  return self._bMulticast == true
end

-- Original source @LuaEvent.lua, lines 559-561.
-- First live path: PRIMARY._G[string:LuaEvent][string:IsExec]
LuaEvent.LuaEvent_IsExec = function(self)
  return self._bExec
end

-- Original source @LuaEvent.lua, lines 563-570.
-- First live path: PRIMARY._G[string:LuaEvent][string:RemoveAllListener]
LuaEvent.LuaEvent_RemoveAllListener = function(self)
  self._listeners = {}
  self._pendingListeners = {}
  if self._boundListener then
    self._boundListener = nil
  end
  self._registry_map_ = setmetatable({}, weakmeta_key)
end

return LuaEvent
