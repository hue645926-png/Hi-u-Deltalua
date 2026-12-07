-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Agent.Event.OnceListener
-- Debug source: @OnceListener.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Agent/Event/OnceListener.lua
-- Native chunk: module_bytecode/000018_OnceListener.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local Promise = require("DFM.Business.DataStruct.Common.Base.Promise")
local ListenerHandle = require("DFM.Business.DataStruct.Common.Base.DFUtil.ListenerHandle")
local OnceListener = {}

function OnceListener.New(events, handler, ...)
  local obj = setmetatable({}, {__index = OnceListener})
  obj:Init(events, handler, ...)
  return obj
end

function OnceListener:Init(events, handler, ...)
  self._listenerHandles = {}
  self._listenEvents = events or {}
  self._handler = handler
  self._params = {
    ...
  }
  for _, evt in pairs(self._listenEvents) do
    self._listenerHandles[evt] = evt:AddListener(function(...)
      self:_InternalHandler(evt, ...)
    end)
  end
end

function OnceListener:_InternalHandler(sourceEvent, ...)
  for _, evt in pairs(self._listenEvents) do
    evt:RemoveListenerByHandle(self._listenerHandles[evt])
  end
  self._sourceEvent = sourceEvent
  self._eventParams = {
    ...
  }
  self._handler(table.unpack(self._params))
end

function OnceListener:GetSourceEvent()
  return self._sourceEvent
end

function OnceListener:GetEventParameter()
  return self._eventParams
end

local UDFMGameplayDelegates = import("DFMGameplayDelegates")

local function GetDFMGameplayDelegate(delegateName)
  local UDFMGameplayDelegatesIns = UDFMGameplayDelegates.Get(GetWorld())
  if not UDFMGameplayDelegatesIns then
    return nil
  end
  return UDFMGameplayDelegatesIns[delegateName]
end

function OnceListener.ListenDFMGameplayDelegateOnce(delegateName)
  local delegate = GetDFMGameplayDelegate(delegateName)
  if not delegate then
    error("ListenDFMGameplayDelegateOnce failed, delegateName: ", delegateName)
  end
  local p = Promise.New()
  local delegateHandle
  delegateHandle = delegate:Add(function(...)
    if GetDFMGameplayDelegate(delegateName) then
      GetDFMGameplayDelegate(delegateName):Remove(delegateHandle)
    end
    p:Resolve(...)
  end)
  return p
end

function OnceListener.ListenLuaEventOnce(event)
  local p = Promise.New()
  local handle
  handle = ListenerHandle.New(event, function(...)
    handle:Remove()
    p:Resolve(...)
  end)
  return p
end

function OnceListener.WaitGameflowEvent(baseEvent, optGameFlow, optExpectNext)
  local p = Promise.New()
  local handle
  handle = ListenerHandle.New(baseEvent, function(gameFlow)
    if not optGameFlow then
      handle:Remove()
      p:Resolve(gameFlow)
      return
    end
    if gameFlow == optGameFlow then
      handle:Remove()
      p:Resolve(gameFlow)
      return
    end
    if optExpectNext and optGameFlow and gameFlow ~= optExpectNext then
      handle:Remove()
      p:Reject(gameFlow)
      return
    end
  end)
  return p
end

function OnceListener.WaitNextGameflowEnter(optGameFlow, optExpectNext)
  return OnceListener.WaitGameflowEvent(LuaGlobalEvents.evtGameFlowChangeEnter, optGameFlow, optExpectNext)
end

function OnceListener.WaitNextGameflowLeave(optGameFlow, optExpectNext)
  return OnceListener.WaitGameflowEvent(LuaGlobalEvents.evtGameFlowChangeLeave, optGameFlow, optExpectNext)
end

function OnceListener.WaitUIClose(uiIns)
  local p = Promise.New()
  uiIns:AddCloseCallBack(function()
    p:Resolve(uiIns)
  end)
  return p
end

function OnceListener.AsyncShowUIAndWait(uiid, ...)
  local pClose = Promise.New()
  Promise.AsyncShowUI(uiid, ...):Then(function(uiIns)
    OnceListener.WaitUIClose(uiIns):PassThrough(pClose)
  end)
  return pClose
end

function OnceListener.AsyncShowUIWaitLoadAndClose(uiid, ...)
  local pClose = Promise.New()
  local pLoadFinish = Promise.AsyncShowUI(uiid, ...)
  pLoadFinish:Then(function(uiIns)
    OnceListener.WaitUIClose(uiIns):PassThrough(pClose)
  end)
  return pLoadFinish, pClose
end

return OnceListener
