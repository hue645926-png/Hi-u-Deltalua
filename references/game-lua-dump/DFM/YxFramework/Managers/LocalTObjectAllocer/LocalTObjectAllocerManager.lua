-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.LocalTObjectAllocer.LocalTObjectAllocerManager
-- Debug sources: @LocalTObjectAllocerManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LocalTObjectAllocerManager = {}

-- Original source @LocalTObjectAllocerManager.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LocalTObjectAllocer.LocalTObjectAllocerManager][string:Ctor]
LocalTObjectAllocerManager.Ctor = function(self)
  self._buckets = {}
end

-- Original source @LocalTObjectAllocerManager.lua, lines 19-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LocalTObjectAllocer.LocalTObjectAllocerManager][string:Relloc]
LocalTObjectAllocerManager.Relloc = function(self, asize, nsize, owner)
  asize = setdefault(asize, 0)
  nsize = setdefault(nsize, 0)
  local count = self:Count()
  if 0 < count then
    local robj = table.remove(self._buckets, count)
    table.clear(robj)
    return robj
  end
  local obj = table.create(asize, nsize)
  return obj
end

-- Original source @LocalTObjectAllocerManager.lua, lines 32-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LocalTObjectAllocer.LocalTObjectAllocerManager][string:Free]
LocalTObjectAllocerManager.Free = function(self, obj, owner)
  if obj == nil or not table.istable(obj) then
    logerror("LocalTObjectAllocerManager::Free, obj is error")
    return
  end
  table.clear(obj)
  local index = self:Count() + 1
  table.insert(self._buckets, index, obj)
end

-- Original source @LocalTObjectAllocerManager.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.LocalTObjectAllocer.LocalTObjectAllocerManager][string:Count]
LocalTObjectAllocerManager.Count = function(self)
  return #self._buckets
end

return LocalTObjectAllocerManager
