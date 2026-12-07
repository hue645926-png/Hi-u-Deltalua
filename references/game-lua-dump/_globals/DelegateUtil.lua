-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DelegateUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DelegateUtil = {}

-- Original source @DelegateUtil.lua, lines 5-30.
-- First live path: PRIMARY._G[string:CreateCallBack]
DelegateUtil.CreateCallBack = function(callback, caller, ...)
  if type(caller) ~= "table" or caller._meta_ == nil then
    error("CreateCallBack error, caller must be a class ins")
  end
  local callDelegate = DelegateUtil.InitCallback(callback, caller, ...)
  local len_origin = select("#", ...)

  local function f(...)
    local args = {
      ...
    }
    local len_exec = select("#", ...)
    for i = 1, len_exec do
      callDelegate.parameters[i + len_origin] = args[i]
    end
    local caller = getfromweak(callDelegate.callerWeak)
    if caller == nil or hasdestroy(caller) then
      local debugInfo = debug.getinfo(callback)
      print("callDelegate.caller has been release, cancel delegate", debugInfo.short_src, "line: ", debugInfo.linedefined)
      return
    end
    
    local function truecall()
      callDelegate.result = callDelegate:Do(unpack(callDelegate.parameters, 1, len_origin + len_exec))
    end
    
    trycall(truecall)
    return callDelegate.result
  end

  return f, callDelegate
end

-- Original source @DelegateUtil.lua, lines 11-28.
-- First live path: PRIMARY.debug.registry[number:67]
DelegateUtil.DelegateUtil = function(...)
  local args = {
    ...
  }
  local len_exec = select("#", ...)
  for i = 1, len_exec do
    callDelegate.parameters[i + len_origin] = args[i]
  end
  local caller = getfromweak(callDelegate.callerWeak)
  if caller == nil or hasdestroy(caller) then
    local debugInfo = debug.getinfo(callback)
    print("callDelegate.caller has been release, cancel delegate", debugInfo.short_src, "line: ", debugInfo.linedefined)
    return
  end

  local function truecall()
    callDelegate.result = callDelegate:Do(unpack(callDelegate.parameters, 1, len_origin + len_exec))
  end

  trycall(truecall)
  return callDelegate.result
end

-- Original source @DelegateUtil.lua, lines 36-39.
-- First live path: PRIMARY._G[string:CreateCPlusCallBack]
DelegateUtil.CreateCPlusCallBack = function(callback, caller, ...)
  local f, callDelegate = CreateCallBack(callback, caller, ...)
  return f
end

-- Original source @DelegateUtil.lua, lines 44-61.
-- First live path: PRIMARY._G[string:SafeCallBack]
DelegateUtil.SafeCallBack = function(callback, caller, ...)
  local callDelegate = DelegateUtil.InitCallback(callback, caller, ...)
  local len_origin = callDelegate.parameters.n

  local function f(...)
    local args = {
      ...
    }
    local len_exec = select("#", ...)
    for i = 1, len_exec do
      callDelegate.parameters[i + len_origin] = args[i]
    end
    
    local function trucall()
      callDelegate.result = callDelegate:Do(unpack(callDelegate.parameters, 1, len_origin + len_exec))
    end
    
    trycall(trucall)
    return callDelegate.result
  end

  return f, callDelegate
end

-- Original source @DelegateUtil.lua, lines 47-59.
-- First live path: PRIMARY.debug.registry[number:883]
DelegateUtil.DelegateUtil__L47_59 = function(...)
  local args = {
    ...
  }
  local len_exec = select("#", ...)
  for i = 1, len_exec do
    callDelegate.parameters[i + len_origin] = args[i]
  end

  local function trucall()
    callDelegate.result = callDelegate:Do(unpack(callDelegate.parameters, 1, len_origin + len_exec))
  end

  trycall(trucall)
  return callDelegate.result
end

-- Original source @DelegateUtil.lua, lines 69-73.
-- First live path: PRIMARY._G[string:DelegateUtil][string:InitCallback]
DelegateUtil.DelegateUtil_InitCallback = function(callback, caller, ...)
  local callDelegate = DelegateUtil._CreateDelegate(callback, ...)
  callDelegate:Init(callback, caller)
  return callDelegate
end

-- Original source @DelegateUtil.lua, lines 75-98.
-- First live path: PRIMARY._G[string:DelegateUtil][string:_CreateDelegate]
DelegateUtil.DelegateUtil_CreateDelegate = function(callback, ...)
  assert(callback, "DelegateUtil._CreateDelegate callback is nil")
  local callDelegate
  if DelegateUtil.__is_pool_enable__ and #DelegateUtil.__delegate_pool__ > 0 then
    callDelegate = DelegateUtil.__delegate_pool__[1]
    table.remove(DelegateUtil.__delegate_pool__, 1)
  else
    callDelegate = {
      Do = DelegateUtil._Do,
      Init = DelegateUtil._Init,
      Clear = DelegateUtil._Clear,
      SetParams = DelegateUtil._SetParams,
      GetParams = DelegateUtil._GetParams,
      Destroy = DelegateUtil._Destroy
    }
  end
  callDelegate.bIsValid = true
  callDelegate.bExec = false
  callDelegate.bAnonymous = false
  callDelegate:SetParams(...)
  return callDelegate
end

-- Original source @DelegateUtil.lua, lines 100-119.
-- First live path: PRIMARY._G[string:DelegateUtil][string:_Do]
DelegateUtil.DelegateUtil_Do = function(callDelegate, ...)
  if callDelegate.callback then
    if callDelegate.bAnonymous then
      callDelegate.bExec = true
      return callDelegate.callback(...)
    else
      local caller = getfromweak(callDelegate.callerWeak)
      if caller == nil or type(caller) ~= GlobalStr.TABLE or hasdestroy(caller) then
        local debugInfo = debug.getinfo(callDelegate.callback)
        print("[非匿名] callDelegate.caller has been release, cancel delegate", debugInfo.short_src, "line: ", debugInfo.linedefined)
        return
      else
        callDelegate.bExec = true
        return callDelegate.callback(caller, ...)
      end
    end
  else
    return false
  end
end

-- Original source @DelegateUtil.lua, lines 121-129.
-- First live path: PRIMARY._G[string:DelegateUtil][string:_Init]
DelegateUtil.DelegateUtil_Init = function(callDelegate, callback, caller)
  callDelegate.callback = callback
  callDelegate.callerWeak = makeweak(caller)
  if caller == nil then
    callDelegate.bAnonymous = true
  else
    callDelegate.bAnonymous = false
  end
end

-- Original source @DelegateUtil.lua, lines 131-133.
-- First live path: PRIMARY._G[string:DelegateUtil][string:_Clear]
DelegateUtil.DelegateUtil_Clear = function(callDelegate)
  DelegateUtil._Init(callDelegate, nil, nil)
end

-- Original source @DelegateUtil.lua, lines 135-138.
-- First live path: PRIMARY._G[string:DelegateUtil][string:_SetParams]
DelegateUtil.DelegateUtil_SetParams = function(callDelegate, ...)
  callDelegate.parameters = setmetatable({
    ...
  }, weakmeta)
  callDelegate.parameters.n = select("#", ...)
end

-- Original source @DelegateUtil.lua, lines 140-144.
-- First live path: PRIMARY._G[string:DelegateUtil][string:_GetParams]
DelegateUtil.DelegateUtil_GetParams = function(callDelegate)
  local parameters = callDelegate.parameters
  local len = callDelegate.parameters.n
  return unpack(parameters, 1, len)
end

-- Original source @DelegateUtil.lua, lines 146-152.
-- First live path: PRIMARY._G[string:DelegateUtil][string:_Destroy]
DelegateUtil.DelegateUtil_Destroy = function(callDelegate)
  callDelegate:Clear()
  callDelegate.bIsValid = false
  if DelegateUtil.__is_pool_enable__ and #DelegateUtil.__delegate_pool__ < DelegateUtil._pool_max_length then
    table.insert(DelegateUtil.__delegate_pool__, callDelegate)
  end
end

-- Original source @DelegateUtil.lua, lines 154-165.
-- First live path: PRIMARY._G[string:DelegateUtil][string:ReleasePool]
DelegateUtil.DelegateUtil_ReleasePool = function()
  if DelegateUtil.__is_pool_enable__ then
    DelegateUtil.__is_pool_enable__ = false
    if #DelegateUtil.__delegate_pool__ > 0 then
      for idx, reuseDelegate in ipairs(DelegateUtil.__delegate_pool__) do
        reuseDelegate:Destroy()
      end
    end
    DelegateUtil.__delegate_pool__ = {}
    DelegateUtil.__is_pool_enable__ = true
  end
end

return DelegateUtil
