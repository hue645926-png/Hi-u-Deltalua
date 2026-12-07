-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.DFUtil.ListenerHandle
-- Debug source: @ListenerHandle.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/DFUtil/ListenerHandle.lua
-- Native chunk: module_bytecode/000025_ListenerHandle.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local ListenerHandle = {}

function ListenerHandle.New(luaEvent, func, owner)
  local obj = setmetatable({}, {__index = ListenerHandle})
  obj:Init(luaEvent, func, owner)
  return obj
end

function ListenerHandle:Init(luaEvent, func, owner)
  self:Listen(luaEvent, func, owner)
end

function ListenerHandle:Listen(luaEvent, func, owner)
  self:Remove()
  if not luaEvent or not func then
    return
  end
  self.evt = makeweak(luaEvent)
  if luaEvent:IsMulticast() then
    self.handle = luaEvent:AddListener(func, owner)
  else
    self.handle = luaEvent:Bind(func, owner)
  end
end

function ListenerHandle:IsAlive()
  if not self.handle then
    return false
  end
  local evt = getfromweak(self.evt)
  if not evt then
    return false
  end
  if evt:GetHandleInfoByHandle(self.handle) then
    return true
  end
  return false
end

function ListenerHandle:_RemoveUnchecked()
  local evt = getfromweak(self.evt)
  if evt:IsMulticast() then
    evt:RemoveListenerByHandle(self.handle)
  else
    evt:UnbindByHandle(self.handle)
  end
end

function ListenerHandle:Remove()
  if self:IsAlive() then
    self:_RemoveUnchecked()
  end
end

return ListenerHandle
