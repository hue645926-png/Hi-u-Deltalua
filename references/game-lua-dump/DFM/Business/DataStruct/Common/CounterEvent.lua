-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.CounterEvent
-- Debug source: @CounterEvent.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/CounterEvent.lua
-- Native chunk: module_bytecode/000041_CounterEvent.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local CounterEvent = class("CounterEvent", Object)

function CounterEvent:Ctor(invokeCount, bInvokeFromCount)
  self._invokeCount = invokeCount
  self._bInvokeFromCount = setdefault(bInvokeFromCount, true)
  self._invokedCount = 0
  self._callback = nil
  self._events = nil
end

function CounterEvent:Reset()
  self._events = nil
  self._invokedCount = 0
end

function CounterEvent:BindCallbcak(callback)
  self._callback = callback
end

function CounterEvent:UnBindCallbcak()
  self._callback = nil
end

function CounterEvent:Invoke(key)
  if self._bInvokeFromCount then
    self._invokedCount = self._invokedCount + 1
    self:ProcessInvoke()
    return
  end
  if key == nil then
    return
  end
  self._events = setdefault(self._events, {})
  self._events[key] = true
  self._invokedCount = table.nums(self._events)
  self:ProcessInvoke()
end

function CounterEvent:ProcessInvoke()
  if self._invokedCount < self._invokeCount then
    return
  end
  if self._callback == nil then
    return
  end
  self._callback()
end

return CounterEvent
