-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Container.RecycleMap
-- Debug source: @RecycleMap.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Container/RecycleMap.lua
-- Native chunk: module_bytecode/000043_RecycleMap.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local RecycleMap = class("RecycleMap", Object)

function RecycleMap:Ctor(inClass, bweak)
  self._class = inClass
  self._alloced = bweak and allocweaktable() or {}
  self._freed = bweak and allocweaktable() or {}
end

function RecycleMap:Destroy()
  for key, value in pairs(self._alloced) do
    trycall(value.Release, value)
  end
  for key, value in pairs(self._freed) do
    trycall(value.Release, value)
  end
  self._alloced = nil
  self._freed = nil
end

function RecycleMap:Add(key)
  if key == nil then
    return
  end
  local instance = self._alloced[key]
  if instance ~= nil then
    return instance
  end
  local freeCount = #self._freed
  if 0 < freeCount then
    instance = table.remove(self._freed, freeCount)
  else
    instance = self._class:New()
  end
  self._alloced[key] = instance
  return instance
end

function RecycleMap:Remove(key)
  if key == nil then
    return false
  end
  return self:_InternalRemove(key)
end

function RecycleMap:Clear()
  local keys = {}
  for key, value in pairs(self._alloced) do
    keys[#keys + 1] = key
  end
  for index, value in ipairs(keys) do
    self:Remove(value)
  end
end

function RecycleMap:Get(key)
  if key == nil then
    return nil
  end
  local instance = self._alloced[key]
  return instance
end

function RecycleMap:Contains(key)
  local instance = self:Get(key)
  return instance ~= nil
end

function RecycleMap:GetAlloced()
  return self._alloced
end

function RecycleMap:GetCount()
  if self._alloced == nil then
    return 0
  end
  return table.nums(self._alloced)
end

function RecycleMap:GetReleased()
  if self._alloced == nil or self._freed == nil then
    return true
  end
  return false
end

function RecycleMap:_InternalRemove(key)
  local instance = self:Get(key)
  if instance == nil then
    return false
  end
  self._alloced[key] = nil
  self:_InternalRemove2Freed(instance)
  return true
end

function RecycleMap:_InternalRemove2Freed(instance)
  if instance == nil then
    return
  end
  local index = #self._freed
  index = index + 1
  self._freed[index] = instance
end

return RecycleMap
