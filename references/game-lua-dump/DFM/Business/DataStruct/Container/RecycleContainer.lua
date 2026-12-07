-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Container.RecycleContainer
-- Debug source: @RecycleContainer.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Container/RecycleContainer.lua
-- Native chunk: module_bytecode/000042_RecycleContainer.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local RecycleContainer = class("RecycleContainer", Object)

function RecycleContainer:Ctor(inClass)
  self._class = inClass
  self._alloced = {}
  self._freed = {}
end

function RecycleContainer:Destroy()
  for _, value in ipairs(self._alloced) do
    trycall(value.Release, value)
  end
  for _, value in ipairs(self._freed) do
    trycall(value.Release, value)
  end
  self._alloced = nil
  self._freed = nil
end

function RecycleContainer:Add()
  local instance
  local freeCount = #self._freed
  if 0 < freeCount then
    instance = table.remove(self._freed, freeCount)
  else
    instance = self._class:New()
  end
  local allocCount = self:GetCount()
  self._alloced[allocCount + 1] = instance
  return instance
end

function RecycleContainer:Remove(instance)
  if instance == nil then
    return
  end
  local index = self:_InternalGetIndexFromValue(instance)
  if index < 1 then
    return
  end
  table.remove(self._alloced, index)
  self:_InternalRemove(instance)
end

function RecycleContainer:Reset()
  local count = #self._alloced
  for i = count, 1, -1 do
    local instance = self._alloced[i]
    if instance.Reset ~= nil then
      trycall(instance.Reset, instance)
    end
    self._alloced[i] = nil
    self:_InternalRemove(instance)
  end
end

function RecycleContainer:GetAlloced()
  return self._alloced
end

function RecycleContainer:GetCount()
  if self._alloced == nil then
    return 0
  end
  return #self._alloced
end

function RecycleContainer:Get(index)
  if index == nil then
    return nil
  end
  local count = self:GetCount()
  if index < 1 or index > count then
    return nil
  end
  return self._alloced[index]
end

function RecycleContainer:TakeAllFrom(source)
  self:Reset()
  if source == nil then
    return
  end
  local srcAlloced = source._alloced
  if srcAlloced then
    for i, instance in ipairs(srcAlloced) do
      self._alloced[i] = instance
      srcAlloced[i] = nil
    end
  end
end

function RecycleContainer:_InternalRemove(instance)
  local index = #self._freed
  index = index + 1
  self._freed[index] = instance
end

function RecycleContainer:_InternalGetIndexFromValue(instance)
  local index = 0
  for index, value in ipairs(self._alloced) do
    if value == instance then
      return index
    end
  end
  return index
end

return RecycleContainer
